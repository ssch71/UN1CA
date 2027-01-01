/* Copyright (c) 2027 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.battery;

import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.widget.Toast;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import androidx.preference.SecSwitchPreference;
import androidx.preference.TwoStatePreference;
import com.android.settings.dashboard.DashboardFragment;
import io.mesalabs.unica.utils.Utils;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TreeSet;
import org.json.JSONObject;

/** App switches for one of the three app lists. The selection is applied once, when the page is left. */
public abstract class BatteryAppsFragment extends DashboardFragment implements Preference.OnPreferenceChangeListener {
    public static class Monitored extends BatteryAppsFragment {
        public Monitored() { super(BatteryStore.MONITORED, null); }
    }

    public static class ForceStop extends BatteryAppsFragment {
        public ForceStop() { super(BatteryStore.FORCE_STOP, "force"); }
    }

    public static class Disabled extends BatteryAppsFragment {
        public Disabled() { super(BatteryStore.DISABLED, "disable_apps"); }
    }

    private static final String TAG = "BatteryApps";
    private static final String PREFIX = "unica_battery_";
    private static final String APP = PREFIX + "app_";

    private static final class App {
        String name, label;
        Drawable icon;
        boolean taken;
    }

    private final String list, warning;
    private final Set<String> selected = new TreeSet<String>();
    private List<App> apps = new ArrayList<App>();
    private String query = "";
    private boolean loaded, dirty, warned, system;
    private int generation;

    BatteryAppsFragment(String list, String warning) {
        this.list = list;
        this.warning = warning;
    }

    @Override public final String getLogTag() { return TAG; }

    @Override public final int getMetricsCategory() { return 0x2e8; }

    @Override public final int getPreferenceScreenResId() { return Utils.getResourceId("xml", "unica_battery_apps_settings"); }

    @Override public final void onCreate(Bundle state) {
        super.onCreate(state);
        findPreference(PREFIX + "search").setOnPreferenceChangeListener(this);
        Preference showSystem = findPreference(PREFIX + "system");
        showSystem.setOnPreferenceChangeListener(this);
        // Only monitored apps can be force-stopped, so that list is always complete.
        showSystem.setVisible(!BatteryStore.FORCE_STOP.equals(list));
        load();
    }

    @Override public final void onPause() {
        super.onPause();
        Context context = getContext();
        if (!dirty || context == null) return;
        dirty = false;
        final Set<String> names = new TreeSet<String>(selected);
        BatteryStore.update(context.getApplicationContext(), next -> BatteryStore.put(next, list, names), null);
    }

    private String text(String name) { return BatteryStore.text(getContext(), PREFIX + name); }

    @Override public final boolean onPreferenceChange(Preference preference, Object value) {
        String key = preference.getKey();
        if (key == null || getActivity() == null) return false;
        if (key.equals(PREFIX + "search")) {
            query = value == null ? "" : value.toString().trim();
            preference.setSummary(query.isEmpty() ? text("search_summary") : query);
            show();
            return true;
        }
        final boolean on = Boolean.TRUE.equals(value);
        if (key.equals(PREFIX + "system")) {
            system = on;
            load();
            return true;
        }
        if (!key.startsWith(APP)) return false;
        final String name = key.substring(APP.length());
        if (!on) {
            selected.remove(name);
            dirty = true;
            return true;
        }
        if (selected.size() >= BatteryStore.MAX_APPS) {
            Toast.makeText(getContext(), text("too_many"), Toast.LENGTH_SHORT).show();
            return false;
        }
        if (warning != null && !warned) {
            final TwoStatePreference row = (TwoStatePreference) preference;
            new AlertDialog.Builder(getActivity()).setTitle(text(warning + "_title")).setMessage(text(warning + "_message"))
                    .setPositiveButton(text("continue"), (dialog, which) -> {
                        warned = true;
                        selected.add(name);
                        dirty = true;
                        row.setChecked(true);
                    })
                    .setNegativeButton(text("cancel"), null).show();
            return false;
        }
        selected.add(name);
        dirty = true;
        return true;
    }

    /** Labels and icons are slow to load, so rows are added when the worker is done. */
    private void load() {
        Context context = getContext();
        if (context == null) return;
        final Context app = context.getApplicationContext();
        final int ticket = ++generation;
        final boolean all = system;
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            try {
                final JSONObject config = BatteryStore.load(app);
                final List<App> found = query(app, config, list, all);
                ui.post(() -> {
                    if (ticket != generation || getActivity() == null) return;
                    if (!loaded) {
                        try {
                            selected.addAll(AutoProfile.set(config, list));
                        } catch (Exception error) {
                            Log.w(TAG, "Cannot read the saved apps", error);
                            return;
                        }
                        loaded = true;
                    }
                    apps = found;
                    show();
                });
            } catch (Exception error) {
                Log.w(TAG, "Cannot load apps", error);
            }
        }, TAG).start();
    }

    private static List<App> query(Context context, JSONObject config, String list, boolean all) throws Exception {
        PackageManager pm = context.getPackageManager();
        final Set<String> saved = AutoProfile.set(config, list);
        // Android cannot restrict an app that is switched off, so the two lists exclude each other.
        Set<String> taken = BatteryStore.MONITORED.equals(list) ? AutoProfile.set(config, BatteryStore.DISABLED)
                : BatteryStore.DISABLED.equals(list) ? AutoProfile.set(config, BatteryStore.MONITORED)
                : Collections.<String>emptySet();
        Set<String> names = new TreeSet<String>(saved);
        if (BatteryStore.FORCE_STOP.equals(list)) {
            names.addAll(AutoProfile.set(config, BatteryStore.MONITORED));
        } else if (all) {
            for (ApplicationInfo info : pm.getInstalledApplications(0)) names.add(info.packageName);
        } else {
            Intent launcher = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER);
            for (ResolveInfo info : pm.queryIntentActivities(launcher, 0))
                if (info.activityInfo != null) names.add(info.activityInfo.packageName);
        }
        Set<Integer> guarded = new BatteryEngine(context).protectedAppUids();
        List<App> result = new ArrayList<App>();
        for (String name : names) {
            try {
                ApplicationInfo info = pm.getApplicationInfo(name, 0);
                if (!BatteryEngine.restrictionTarget(info.uid, guarded)) continue;
                App app = new App();
                app.name = name;
                app.label = info.loadLabel(pm).toString();
                app.icon = info.loadIcon(pm);
                app.taken = taken.contains(name);
                result.add(app);
            } catch (PackageManager.NameNotFoundException missing) {
                // Uninstalled since it was selected.
            }
        }
        final Collator collator = Collator.getInstance();
        Collections.sort(result, (a, b) -> {
            boolean first = saved.contains(a.name), second = saved.contains(b.name);
            if (first != second) return first ? -1 : 1;
            int order = collator.compare(a.label, b.label);
            return order != 0 ? order : a.name.compareTo(b.name);
        });
        return result;
    }

    private void show() {
        if (!loaded) return;
        PreferenceGroup group = (PreferenceGroup) findPreference(PREFIX + "app_list");
        group.removeAll();
        Context context = getPrefContext();
        String wanted = query.toLowerCase(Locale.ROOT);
        for (App app : apps) {
            if (!(app.label + " " + app.name).toLowerCase(Locale.ROOT).contains(wanted)) continue;
            SecSwitchPreference row = new SecSwitchPreference(context);
            row.setKey(APP + app.name);
            row.setPersistent(false);
            row.setTitle(app.label);
            row.setSummary(app.taken ? text(BatteryStore.DISABLED.equals(list) ? "taken_monitored" : "taken_disabled") : app.name);
            row.setIcon(app.icon);
            row.setChecked(selected.contains(app.name));
            row.setEnabled(!app.taken);
            row.setOnPreferenceChangeListener(this);
            group.addPreference(row);
        }
        if (group.getPreferenceCount() == 0) {
            Preference empty = new Preference(context);
            empty.setPersistent(false);
            empty.setTitle(text(BatteryStore.FORCE_STOP.equals(list) && apps.isEmpty() ? "no_monitored" : "no_apps"));
            empty.setEnabled(false);
            group.addPreference(empty);
        }
    }
}
