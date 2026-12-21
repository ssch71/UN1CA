// SPDX-License-Identifier: GPL-3.0-or-later
package io.mesalabs.rezoss.qwen;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Key-owning Gallery Shorts fallback (content://io.mesalabs.rezoss.qwen.shorts).
 *
 * <p>Gallery retries a Shorts generation whose Samsung LLM step failed with StoryService's
 * Vertex route; the ROM framework hook (io.mesalabs.unica.StoryShortsHooks) replaces that
 * route's request and calls {@code generate} here with the exact Gemini generateContent
 * request StoryService built (system prompt v7.1, response schema, MEDIA_DATA). Only the
 * project-plan JSON text is returned; StoryService still validates and renders it.
 * One request per call, never retried.
 */
public final class ShortsProvider extends ContentProvider {
    private static final String GALLERY = "com.sec.android.gallery3d";
    private static final String STORY = "com.samsung.storyservice";
    /** Samsung platform certificate StoryService is signed with (SHA-256). */
    private static final String STORY_CERT = "34df0e7a9f1cf1892e45c056b4973cd81ccf148a4050d11aea4ac5a65f900a42";
    private static final String TAG = "UN1CA_SHORTS";
    private static final int MAX_REQUEST = 900 * 1024;
    private static final int MAX_REPLY = 4 * 1024 * 1024;
    private static final AtomicBoolean BUSY = new AtomicBoolean();

    @Override public boolean onCreate() { return true; }

    /** @return true for StoryService, false for Gallery; throws for anyone else. */
    private boolean authorize() {
        PackageManager pm = getContext().getPackageManager();
        int caller = Binder.getCallingUid();
        try {
            if (caller == pm.getApplicationInfo(STORY, 0).uid
                    && pm.hasSigningCertificate(caller, hex(STORY_CERT), PackageManager.CERT_INPUT_SHA256))
                return true;
        } catch (PackageManager.NameNotFoundException ignored) {
        }
        try {
            if (caller == pm.getApplicationInfo(GALLERY, 0).uid
                    && pm.checkSignatures(caller, getContext().getApplicationInfo().uid) == PackageManager.SIGNATURE_MATCH)
                return false;
        } catch (PackageManager.NameNotFoundException ignored) {
        }
        throw new SecurityException("StoryService or Gallery required");
    }

    @Override public Bundle call(String method, String arg, Bundle extras) {
        boolean story = authorize();
        Bundle out = new Bundle();
        long identity = Binder.clearCallingIdentity();
        try {
            if ("config".equals(method)) {
                out.putBoolean("enabled", ShortsSettingsStore.enabled(getContext()));
                out.putString("model", ShortsSettingsStore.model(getContext()));
                return out;
            }
            if (!story || !"generate".equals(method) || extras == null) throw new IllegalArgumentException("Unknown Shorts request");
            if (!ShortsSettingsStore.enabled(getContext())) return fail(out, "Shorts API fallback is disabled");
            if (!BUSY.compareAndSet(false, true)) return fail(out, "Another Shorts plan is running");
            try {
                return generate(extras, out);
            } finally {
                BUSY.set(false);
            }
        } finally {
            Binder.restoreCallingIdentity(identity);
        }
    }

    private static Bundle fail(Bundle out, String message) {
        out.putBoolean("ok", false);
        out.putString("error", message);
        return out;
    }

    private Bundle generate(Bundle extras, Bundle out) {
        String stage = "prepare", key = null;
        try {
            String request = extras.getString("request", "");
            if (request.isEmpty() || request.length() > MAX_REQUEST) throw new IOException("Invalid request size " + request.length());
            int timeout = Math.max(10000, Math.min(extras.getInt("timeout_ms", 55000), 170000));
            JSONObject gemini = new JSONObject(request);
            boolean openrouter = ShortsSettingsStore.openrouter(getContext());
            key = ShortsSettingsStore.key(getContext());
            String model = ShortsSettingsStore.model(getContext());
            JSONObject config = gemini.optJSONObject("generationConfig");
            // thinkingLevel exists only on Gemini 3+; older models reject the field.
            if (config != null && !model.startsWith("gemini-3")) config.remove("thinkingConfig");
            JSONObject body = openrouter ? toChat(gemini, model) : gemini;
            stage = "submit";
            long start = System.currentTimeMillis();
            HttpURLConnection c = (HttpURLConnection) new URL(ShortsSettingsStore.endpoint(getContext())).openConnection();
            byte[] reply;
            try {
                c.setConnectTimeout(15000);
                c.setReadTimeout(timeout);
                c.setInstanceFollowRedirects(false);
                c.setRequestMethod("POST");
                if (openrouter) c.setRequestProperty("Authorization", "Bearer " + key);
                else c.setRequestProperty("x-goog-api-key", key);
                c.setRequestProperty("Content-Type", "application/json");
                c.setDoOutput(true);
                byte[] bytes = body.toString().getBytes(StandardCharsets.UTF_8);
                c.setFixedLengthStreamingMode(bytes.length);
                try (OutputStream os = c.getOutputStream()) { os.write(bytes); }
                int status = c.getResponseCode();
                if (status < 200 || status >= 300) throw new IOException("HTTP " + status + errorDetail(c, key));
                stage = "response";
                reply = read(c.getInputStream(), MAX_REPLY);
            } finally {
                c.disconnect();
            }
            String text = text(new JSONObject(new String(reply, StandardCharsets.UTF_8)));
            new JSONObject(text); // StoryService expects exactly one JSON object
            android.util.Log.i(TAG, "plan ok model=" + ShortsSettingsStore.model(getContext()) + " chars=" + text.length()
                + " ms=" + (System.currentTimeMillis() - start));
            out.putBoolean("ok", true);
            out.putString("content", text);
            return out;
        } catch (Exception e) {
            String message = e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage();
            if (key != null && !key.isEmpty()) message = message.replace(key, "[key redacted]");
            message = message.replaceAll("[\\r\\n\\t]+", " ");
            message = message.substring(0, Math.min(300, message.length()));
            android.util.Log.e(TAG, stage + " " + e.getClass().getSimpleName() + ": " + message);
            return fail(out, stage + ": " + message);
        }
    }

    /** Gemini generateContent request -> OpenRouter chat/completions with JSON output. */
    static JSONObject toChat(JSONObject gemini, String model) throws Exception {
        JSONArray messages = new JSONArray();
        String system = parts(gemini.optJSONObject("systemInstruction"));
        if (!system.isEmpty()) messages.put(new JSONObject().put("role", "system").put("content", system));
        JSONArray contents = gemini.optJSONArray("contents");
        for (int i = 0; contents != null && i < contents.length(); i++) {
            JSONObject content = contents.optJSONObject(i);
            String role = "model".equals(content.optString("role")) ? "assistant" : "user";
            messages.put(new JSONObject().put("role", role).put("content", parts(content)));
        }
        JSONObject config = gemini.optJSONObject("generationConfig");
        JSONObject chat = new JSONObject().put("model", model).put("messages", messages)
            .put("response_format", new JSONObject().put("type", "json_object"))
            .put("reasoning", new JSONObject().put("effort", "low").put("exclude", true));
        if (config != null) {
            if (config.has("temperature")) chat.put("temperature", config.optDouble("temperature"));
            if (config.has("maxOutputTokens")) chat.put("max_tokens", config.optInt("maxOutputTokens"));
        }
        return chat;
    }

    private static String parts(JSONObject content) {
        JSONArray parts = content == null ? null : content.optJSONArray("parts");
        StringBuilder sb = new StringBuilder();
        for (int i = 0; parts != null && i < parts.length(); i++) {
            JSONObject part = parts.optJSONObject(i);
            if (part != null && !part.optBoolean("thought")) sb.append(part.optString("text"));
        }
        return sb.toString();
    }

    /** Text of a Gemini or chat/completions reply, without code fences. */
    static String text(JSONObject reply) throws IOException {
        String text;
        JSONArray choices = reply.optJSONArray("choices");
        if (choices != null) {
            JSONObject choice = choices.optJSONObject(0);
            JSONObject message = choice == null ? null : choice.optJSONObject("message");
            text = message == null ? "" : message.optString("content");
            if (text.isEmpty()) {
                JSONObject error = reply.optJSONObject("error");
                throw new IOException(error != null ? "Provider error: " + error.optString("message")
                    : "Empty reply (finish_reason=" + (choice == null ? "" : choice.optString("finish_reason")) + ")");
            }
        } else {
            JSONArray candidates = reply.optJSONArray("candidates");
            if (candidates == null || candidates.length() == 0) {
                JSONObject feedback = reply.optJSONObject("promptFeedback");
                throw new IOException("No candidates" + (feedback != null ? " (" + feedback.optString("blockReason") + ")" : ""));
            }
            text = parts(candidates.optJSONObject(0).optJSONObject("content"));
            if (text.isEmpty()) throw new IOException("Empty reply (finishReason=" + candidates.optJSONObject(0).optString("finishReason") + ")");
        }
        text = text.trim();
        if (text.startsWith("```")) {
            int nl = text.indexOf('\n'), end = text.lastIndexOf("```");
            if (nl > 0 && end > nl) text = text.substring(nl + 1, end).trim();
        }
        return text;
    }

    private static String errorDetail(HttpURLConnection c, String key) {
        try (InputStream e = c.getErrorStream()) {
            if (e == null) return "";
            JSONObject error = new JSONObject(new String(read(e, 64 * 1024), StandardCharsets.UTF_8)).optJSONObject("error");
            String m = error == null ? "" : error.optString("message");
            return m.isEmpty() ? "" : ": " + m.replace(key, "[key redacted]");
        } catch (Exception ignored) {
            return "";
        }
    }

    private static byte[] read(InputStream in, int limit) throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[65536];
        int n;
        while ((n = in.read(buffer)) != -1) {
            if (bytes.size() + n > limit) throw new IOException("Data exceeds limit");
            bytes.write(buffer, 0, n);
        }
        return bytes.toByteArray();
    }

    private static byte[] hex(String s) {
        byte[] b = new byte[s.length() / 2];
        for (int i = 0; i < b.length; i++) b[i] = (byte) Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
        return b;
    }

    @Override public String getType(Uri u) { return "application/octet-stream"; }
    @Override public Cursor query(Uri u, String[] p, String s, String[] a, String o) { throw new UnsupportedOperationException(); }
    @Override public Uri insert(Uri u, ContentValues v) { throw new UnsupportedOperationException(); }
    @Override public int update(Uri u, ContentValues v, String s, String[] a) { throw new UnsupportedOperationException(); }
    @Override public int delete(Uri u, String s, String[] a) { throw new UnsupportedOperationException(); }
}
