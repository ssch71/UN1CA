/* Copyright (c) 2027 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.battery;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import io.mesalabs.unica.utils.Utils;
import java.util.Collection;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/** Serializes every configuration change made by the Battery Saving screens. */
final class BatteryStore {
    static final int MAX_APPS = 100;
    static final String MONITORED = "apps", FORCE_STOP = "killApps", DISABLED = "disabledApps";
    private static final String[] APP_LISTS = {MONITORED, FORCE_STOP, DISABLED};
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();
    private static final Handler UI = new Handler(Looper.getMainLooper());

    /** Details of the last failed operation, or an empty string. */
    static volatile String lastError = "";

    interface Task { void run() throws Exception; }
    interface Edit { void apply(JSONObject config) throws Exception; }

    private BatteryStore() {}

    /** A change clears the last error when it succeeds. */
    static void run(Context app, Task task, Runnable done) {
        run(app, task, true, done);
    }

    /** A read leaves it alone: loading the saved file says nothing about a change that failed. */
    static void read(Context app, Task task, Runnable done) {
        run(app, task, false, done);
    }

    private static void run(final Context app, final Task task, final boolean change, final Runnable done) {
        WORKER.execute(() -> {
            try {
                task.run();
                if (change) lastError = "";
            } catch (Exception error) {
                lastError = BatteryEngine.describe(error);
                AutoRestrict.log(app, lastError);
            }
            if (done != null) UI.post(done);
        });
    }

    /** Edit the saved configuration. Device state is only touched while the feature is (or was) on. */
    static void update(final Context app, final Edit edit, final Runnable done) {
        run(app, () -> {
            synchronized (AutoRestrict.class) {
                JSONObject config = AutoRestrict.load(app);
                boolean active = config.optBoolean("enabled");
                edit.apply(config);
                prune(app, config);
                JSONObject next = AutoProfile.validate(config);
                if (active || next.optBoolean("enabled")) AutoRestrict.apply(app, next);
                else AutoRestrict.save(app, next);
            }
        }, done);
    }

    /** The configuration after every queued change. Never call this on the main thread. */
    static JSONObject load(final Context app) throws Exception {
        return WORKER.submit(() -> AutoRestrict.load(app)).get();
    }

    /** Uninstalled or newly protected apps would make every later apply fail. */
    private static void prune(Context app, JSONObject config) throws Exception {
        Set<Integer> guarded = null;
        for (String list : APP_LISTS) {
            Set<String> names = new TreeSet<String>(AutoProfile.set(config, list));
            if (names.isEmpty()) continue;
            if (guarded == null) guarded = new BatteryEngine(app).protectedAppUids();
            for (String name : names.toArray(new String[0])) {
                try {
                    int uid = app.getPackageManager().getApplicationInfo(name, 0).uid;
                    if (!BatteryEngine.restrictionTarget(uid, guarded)) names.remove(name);
                } catch (PackageManager.NameNotFoundException missing) {
                    names.remove(name);
                }
            }
            put(config, list, names);
        }
        Set<String> force = new TreeSet<String>(AutoProfile.set(config, FORCE_STOP));
        force.retainAll(AutoProfile.set(config, MONITORED));
        put(config, FORCE_STOP, force);
    }

    static void put(JSONObject config, String list, Collection<String> names) throws Exception {
        config.put(list, new JSONArray(names));
    }

    static String text(Context context, String name) {
        int id = Utils.getResourceId("string", name);
        return id == 0 ? name : context.getString(id);
    }
}
