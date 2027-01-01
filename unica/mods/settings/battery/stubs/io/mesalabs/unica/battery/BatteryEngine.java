// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package io.mesalabs.unica.battery;
// The backend is kept as smali in 0003-Add-Battery-Saving-controls.patch.
public class BatteryEngine {
    BatteryEngine(android.content.Context context) {}
    static void atomic(java.io.File file, String text) throws Exception {}
    static String describe(Throwable error) { throw new RuntimeException(); }
    static boolean restrictionTarget(int uid, java.util.Set<Integer> guarded) { throw new RuntimeException(); }
    java.util.Set<Integer> protectedAppUids() throws Exception { throw new RuntimeException(); }
    org.json.JSONObject execute(String operation, org.json.JSONObject profile) throws Exception { throw new RuntimeException(); }
}
