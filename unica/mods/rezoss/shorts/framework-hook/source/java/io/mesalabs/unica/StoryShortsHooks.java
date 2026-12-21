// Copyright (c) 2026 Rezoss
// SPDX-License-Identifier: GPL-3.0-or-later
package io.mesalabs.unica;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemProperties;
import android.util.Log;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import org.json.JSONObject;

/**
 * Gallery Shorts support inside com.samsung.storyservice (S26U One UI 9.5 beta 3 StoryService 12.5.47).
 *
 * <p>StoryService shares android.uid.cmhservice with other Samsung-signed apps, so it cannot be
 * patched or re-signed. Instrumentation.newApplication calls {@link #onNewApplication} in every
 * app process; it returns immediately unless the process belongs to StoryService versionCode
 * {@link #VERSION} and persist.sys.unica.story_shorts is not false. The obfuscated names are pinned
 * to that version. LSPlant comes from libunica_mosey.so (wifi-mosey gms-framework-hook) through
 * MoseyGmsHooks.nativeHook; without it nothing is hooked.
 *
 * <ul>
 *   <li>k4.h.m(): StoryService's own COMMON_CONFIG_AI_VERSION >= 20271 Shorts prerequisite -> true.
 *       S23U keeps AI_VERSION 20263 globally so other apps are unaffected.</li>
 *   <li>s4.l0 (Vertex LLM client, unused in release builds: its service-account asset is absent).
 *       Gallery retries a failed Samsung LLM step with llm_model=vertex_3.5_flash; when the UN1CA AI
 *       backend Shorts fallback is enabled, B() reports ready and t() sends the exact Gemini request
 *       StoryService built (s4.n0.b) to content://io.mesalabs.rezoss.qwen.shorts and returns the
 *       plan JSON text. Disabled -> original methods (they fail on the missing credential).</li>
 * </ul>
 */
public final class StoryShortsHooks {
    private static final String TAG = "UnicaShorts";
    private static final String PKG = "com.samsung.storyservice";
    private static final long VERSION = 1254700000L;
    private static final String PROP = "persist.sys.unica.story_shorts";
    private static final Uri BACKEND = Uri.parse("content://io.mesalabs.rezoss.qwen.shorts");
    /** StoryService waits 60 s for the whole generation; leave room for project building. */
    private static final int TIMEOUT_MS = 45000;

    private static boolean sDone;
    private static Context sContext;
    private static Method sAiVersion, sReady, sPlan, sBuildRequest;
    private static Object sUnit;

    private final int mKind;

    private StoryShortsHooks(int kind) { mKind = kind; }

    /** Called from Instrumentation.newApplication(ClassLoader, String, Context). */
    public static void onNewApplication(Context context) {
        try {
            if (sDone || context == null || !PKG.equals(context.getPackageName())) return;
            sDone = true;
            if (!SystemProperties.getBoolean(PROP, true)) {
                Log.i(TAG, "disabled by " + PROP);
                return;
            }
            long version = context.getPackageManager().getPackageInfo(PKG, 0).getLongVersionCode();
            if (version != VERSION) {
                Log.w(TAG, "StoryService " + version + " != " + VERSION + "; not hooking");
                return;
            }
            install(context);
        } catch (Throwable t) {
            Log.w(TAG, "initialization failed: " + t);
        }
    }

    private static void install(Context context) throws Throwable {
        sContext = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        ClassLoader cl = context.getClassLoader();
        Class<?> vertex = cl.loadClass("s4.l0");
        Class<?> plan = cl.loadClass("s4.l");
        Method aiVersion = cl.loadClass("k4.h").getDeclaredMethod("m");
        Method ready = vertex.getDeclaredMethod("B", cl.loadClass("ha.c"));
        Method request = vertex.getDeclaredMethod("t", plan, cl.loadClass("ja.c"));
        sBuildRequest = cl.loadClass("s4.n0").getDeclaredMethod("b", plan, String.class);
        sUnit = cl.loadClass("da.y").getDeclaredField("a").get(null);
        if (aiVersion.getReturnType() != boolean.class || sBuildRequest.getReturnType() != JSONObject.class
                || request.getReturnType() != Object.class || sUnit == null) {
            Log.w(TAG, "unexpected StoryService layout; not hooking");
            return;
        }

        Method nativeHook = Class.forName("io.mesalabs.unica.MoseyGmsHooks")
                .getDeclaredMethod("nativeHook", Method.class, Object.class, Method.class);
        nativeHook.setAccessible(true);
        System.loadLibrary("unica_mosey");
        Method callback = StoryShortsHooks.class.getDeclaredMethod("callback", Object[].class);
        sAiVersion = (Method) nativeHook.invoke(null, aiVersion, new StoryShortsHooks(0), callback);
        if (sAiVersion == null) {
            Log.w(TAG, "AI version hook failed; Shorts stays unavailable");
            return;
        }
        sReady = (Method) nativeHook.invoke(null, ready, new StoryShortsHooks(1), callback);
        sPlan = sReady == null ? null : (Method) nativeHook.invoke(null, request, new StoryShortsHooks(2), callback);
        Log.i(TAG, "installed: ai-version gate" + (sPlan != null ? ", UN1CA AI plan route" : " (plan route hook FAILED)"));
    }

    /** LSPlant callback. Instance methods receive the receiver in args[0]. */
    public Object callback(Object[] args) throws Throwable {
        if (mKind == 0) return Boolean.TRUE;
        if (!fallbackEnabled()) return original(mKind == 1 ? sReady : sPlan, args);
        if (mKind == 1) return sUnit;
        return plan(args[0], args[1]);
    }

    private static Object plan(Object client, Object plan) {
        long start = System.currentTimeMillis();
        String thinking = "LOW";
        try {
            Object level = client.getClass().getDeclaredField("h").get(client);
            if (level instanceof Enum) thinking = ((Enum<?>) level).name();
        } catch (Throwable ignored) {
        }
        JSONObject request;
        try {
            request = (JSONObject) sBuildRequest.invoke(null, plan, thinking);
        } catch (Throwable t) {
            throw new IllegalStateException("UN1CA Shorts: cannot build request: " + cause(t));
        }
        Bundle in = new Bundle();
        in.putString("request", request.toString());
        in.putInt("timeout_ms", TIMEOUT_MS);
        Bundle out;
        try {
            out = sContext.getContentResolver().call(BACKEND, "generate", null, in);
        } catch (Throwable t) {
            throw new IllegalStateException("UN1CA Shorts backend unavailable: " + cause(t));
        }
        if (out == null || !out.getBoolean("ok")) {
            String error = out == null ? "no reply" : out.getString("error", "failed");
            Log.w(TAG, "plan failed after " + (System.currentTimeMillis() - start) + " ms: " + error);
            throw new IllegalStateException("UN1CA Shorts: " + error);
        }
        String content = out.getString("content", "");
        Log.i(TAG, "plan ok chars=" + content.length() + " ms=" + (System.currentTimeMillis() - start));
        return content;
    }

    private static boolean fallbackEnabled() {
        try {
            Bundle config = sContext.getContentResolver().call(BACKEND, "config", null, null);
            return config != null && config.getBoolean("enabled");
        } catch (Throwable t) {
            Log.w(TAG, "backend config unavailable: " + cause(t));
            return false;
        }
    }

    private static Object original(Method backup, Object[] args) throws Throwable {
        Object[] rest = new Object[args.length - 1];
        System.arraycopy(args, 1, rest, 0, rest.length);
        try {
            return backup.invoke(args[0], rest);
        } catch (InvocationTargetException e) {
            throw e.getCause() != null ? e.getCause() : e;
        }
    }

    private static String cause(Throwable t) {
        while (t instanceof InvocationTargetException && t.getCause() != null) t = t.getCause();
        return t.getClass().getSimpleName() + ": " + t.getMessage();
    }
}
