// SPDX-License-Identifier: GPL-3.0-or-later
package com.rezoss.shorts;

import android.app.Application;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.samsung.android.gallery.module.story.shorts.GenResult;

/**
 * Gallery side of the Shorts UN1CA AI fallback (called from ShortsGenerateApiImpl.generate).
 *
 * <p>Samsung first: the original request runs unchanged. Only when StoryService reports an LLM
 * failure (FAIL_LLM_* result codes -100..-199) and the fallback is enabled in AI backend settings
 * is the same request sent once more with llm_model=vertex_3.5_flash. The ROM framework hook in
 * StoryService routes that client to content://io.mesalabs.rezoss.qwen.shorts. Never loops.
 */
public final class ShortsFallback {
    private static final String TAG = "UN1CA_SHORTS";
    private static final String STORY = "com.samsung.storygenprovider";
    private static final Uri BACKEND = Uri.parse("content://io.mesalabs.rezoss.qwen.shorts");
    static final String MODEL = "vertex_3.5_flash";

    private ShortsFallback() {}

    public static GenResult retry(GenResult first, Bundle request) {
        try {
            if (first == null || first.success || request == null) return first;
            int code = first.resultCode;
            if (code > -100 || code < -199 || request.containsKey("llm_model")) return first;
            Context context = app();
            if (context == null) return first;
            Bundle config = context.getContentResolver().call(BACKEND, "config", null, null);
            if (config == null || !config.getBoolean("enabled")) return first;
            Bundle again = new Bundle(request);
            again.putString("llm_model", MODEL);
            Log.i(TAG, "Samsung Shorts plan failed (code " + code + "); trying UN1CA AI backend");
            long start = System.currentTimeMillis();
            Bundle out = context.getContentResolver().call(STORY, "veproject_ondemand", null, again);
            if (out == null) {
                Log.w(TAG, "fallback returned nothing");
                return first;
            }
            GenResult result = new GenResult(out);
            Log.i(TAG, "fallback result code " + result.resultCode + " in " + (System.currentTimeMillis() - start) + " ms");
            return result;
        } catch (Throwable t) {
            Log.w(TAG, "fallback failed: " + t);
            return first;
        }
    }

    private static Context app() {
        try {
            return (Application) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }
}
