// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package io.mesalabs.unica.battery;
import android.content.Context;
import java.io.File;
import org.json.JSONObject;
public final class AutoRestrict {
    static File dir(Context context) { throw new RuntimeException(); }
    static File config(Context context) { throw new RuntimeException(); }
    static JSONObject load(Context context) throws Exception { throw new RuntimeException(); }
    static void save(Context context, JSONObject config) throws Exception {}
    static JSONObject apply(Context context, JSONObject config) throws Exception { throw new RuntimeException(); }
    static void restoreLegacy(Context context) throws Exception {}
    static void log(Context context, String message) {}
}
