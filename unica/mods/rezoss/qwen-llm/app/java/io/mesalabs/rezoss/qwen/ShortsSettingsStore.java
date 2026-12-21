// SPDX-License-Identifier: GPL-3.0-or-later
package io.mesalabs.rezoss.qwen;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * Gallery Shorts fallback routing. Shorts needs a text LLM that returns one JSON project
 * plan, so it reuses the provider and key saved for the Video Generator (Google Gemini or
 * OpenRouter) with its own text model; only the switch and model live here.
 */
final class ShortsSettingsStore {
    static final String ENDPOINT = "https://generativelanguage.googleapis.com/v1beta/models/";
    static final String OPENROUTER = "https://openrouter.ai/api/v1/chat/completions";
    /** Same family Samsung's own StoryService Vertex client uses for this plan. */
    static final String DEFAULT_MODEL = "gemini-3.5-flash";
    private static final String PREFS = "gallery_shorts";

    private ShortsSettingsStore() {}

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE); }

    static String provider(Context c) { return VideoSettingsStore.provider(c); }
    static boolean available(Context c) {
        String p = provider(c);
        return ("google".equals(p) || "openrouter".equals(p)) && VideoSettingsStore.hasKey(c);
    }
    static boolean openrouter(Context c) { return "openrouter".equals(provider(c)); }
    static String label(Context c) { return openrouter(c) ? "OpenRouter" : "Google Gemini"; }
    static String endpoint(Context c) { return openrouter(c) ? OPENROUTER : ENDPOINT + model(c) + ":generateContent"; }

    static boolean enabled(Context c) { return prefs(c).getBoolean("enabled", false) && available(c); }

    static synchronized void select(Context c, boolean enabled) throws Exception {
        if (enabled && !available(c)) throw new IllegalStateException("Save a Google or OpenRouter video API key first.");
        if (!prefs(c).edit().putBoolean("enabled", enabled).commit()) throw new java.io.IOException("Cannot save Shorts settings");
    }

    /** Stored without a vendor prefix; OpenRouter gets "google/" added when no vendor is given. */
    static String model(Context c) {
        String m = prefs(c).getString("model", "");
        if (m.isEmpty()) m = DEFAULT_MODEL;
        if (openrouter(c)) return m.contains("/") ? m : "google/" + m;
        return m.contains("/") ? m.substring(m.indexOf('/') + 1) : m;
    }

    static synchronized void saveModel(Context c, String model) throws Exception {
        model = model == null ? "" : model.trim();
        if (!model.isEmpty() && !model.matches("[A-Za-z0-9._-]{1,64}(/[A-Za-z0-9._:-]{1,128})?"))
            throw new IllegalArgumentException("Enter a text model ID, for example " + DEFAULT_MODEL + ".");
        if (!prefs(c).edit().putString("model", model).commit()) throw new java.io.IOException("Cannot save Shorts model");
    }

    static String key(Context c) throws Exception {
        if (!available(c)) throw new IllegalStateException("Google or OpenRouter key required");
        return VideoSettingsStore.key(c);
    }
}
