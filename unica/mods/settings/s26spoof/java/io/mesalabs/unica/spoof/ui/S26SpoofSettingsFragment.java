/* Copyright (c) 2026 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.spoof.ui;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.util.Log;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import androidx.preference.SecSwitchPreference;
import androidx.preference.TwoStatePreference;
import com.android.settings.dashboard.DashboardFragment;
import io.mesalabs.unica.spoof.S26SpoofApps;
import io.mesalabs.unica.utils.Utils;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;

/** Main switch and app switches for the S26 Ultra spoof, built from stock One UI preferences. */
public class S26SpoofSettingsFragment extends DashboardFragment implements Preference.OnPreferenceChangeListener {
    private static final String TAG = "S26SpoofSettings";
    private static final String KEY_MAIN = "unica_s26_spoof_main";
    private static final String KEY_RESET = "unica_s26_spoof_reset";
    private static final String KEY_APPS = "unica_s26_spoof_apps";
    private static final String APP_PREFIX = "s26_app_";

    static final class App {
        final String name;
        final CharSequence label;
        final Drawable icon;
        final boolean on;

        App(String name, CharSequence label, Drawable icon, boolean on) {
            this.name = name;
            this.label = label;
            this.icon = icon;
            this.on = on;
        }
    }

    @Override public final String getLogTag() { return TAG; }

    @Override public final int getMetricsCategory() { return 0x2e8; }

    @Override public final int getPreferenceScreenResId() {
        return Utils.getResourceId("xml", "unica_s26_spoof_settings");
    }

    @Override public final void onCreate(Bundle state) {
        super.onCreate(state);
        Preference main = findPreference(KEY_MAIN);
        if (main != null) main.setOnPreferenceChangeListener(this);
        loadApps();
    }

    @Override public final void onResume() {
        super.onResume();
        Preference main = findPreference(KEY_MAIN);
        if (main instanceof TwoStatePreference) ((TwoStatePreference) main).setChecked(isOn());
    }

    @Override public final boolean onPreferenceChange(Preference preference, Object value) {
        Context context = getContext();
        String key = preference.getKey();
        if (context == null || key == null || !(value instanceof Boolean)) return false;
        boolean on = ((Boolean) value).booleanValue();
        if (KEY_MAIN.equals(key)) {
            SemSystemProperties.set(S26SpoofApps.PROP, Boolean.toString(on));
            SpoofRestarter.restartSelectedAsync(context);
            return true;
        }
        if (!key.startsWith(APP_PREFIX)) return false;
        String name = key.substring(APP_PREFIX.length());
        Set<String> next = saved(context);
        if (on) next.add(name); else next.remove(name);
        if (!save(context, S26SpoofApps.encode(next))) return false;
        close(context, Collections.singleton(name));
        return true;
    }

    @Override public final boolean onPreferenceTreeClick(Preference preference) {
        if (!KEY_RESET.equals(preference.getKey())) return super.onPreferenceTreeClick(preference);
        Context context = getContext();
        if (context == null) return true;
        Set<String> before = saved(context);
        // Without a saved list the built-in defaults apply.
        if (!save(context, null)) return true;
        Set<String> after = S26SpoofApps.defaults();
        Preference apps = findPreference(KEY_APPS);
        if (apps instanceof PreferenceGroup) {
            PreferenceGroup group = (PreferenceGroup) apps;
            for (int i = 0; i < group.getPreferenceCount(); i++) {
                Preference row = group.getPreference(i);
                String key = row.getKey();
                if (key != null && key.startsWith(APP_PREFIX) && row instanceof TwoStatePreference)
                    ((TwoStatePreference) row).setChecked(after.contains(key.substring(APP_PREFIX.length())));
            }
        }
        Set<String> changed = new HashSet<String>(before);
        changed.addAll(after);
        Set<String> both = new HashSet<String>(before);
        both.retainAll(after);
        changed.removeAll(both);
        close(context, changed);
        return true;
    }

    static boolean isOn() { return SemSystemProperties.getBoolean(S26SpoofApps.PROP, true); }

    static Set<String> saved(Context context) {
        return S26SpoofApps.parse(Settings.Secure.getString(context.getContentResolver(), S26SpoofApps.KEY));
    }

    private static boolean save(Context context, String value) {
        try {
            ContentResolver resolver = context.getContentResolver();
            return Settings.Secure.putString(resolver, S26SpoofApps.KEY, value);
        } catch (RuntimeException error) {
            Log.w(TAG, "Cannot save the app list", error);
            return false;
        }
    }

    /** Close changed apps so the next launch reads the new choice. */
    private static void close(Context context, final Set<String> names) {
        if (!isOn() || names.isEmpty()) return;
        final Context app = context.getApplicationContext();
        new Thread(TAG) {
            @Override public void run() {
                try {
                    SpoofRestarter.kill(app, names, false);
                } catch (Exception error) {
                    Log.w(TAG, "Cannot close changed apps", error);
                }
            }
        }.start();
    }

    /** Labels and icons are slow to load, so rows are added when the worker is done. */
    private void loadApps() {
        Context context = getContext();
        if (context == null) return;
        final Context app = context.getApplicationContext();
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(TAG) {
            @Override public void run() {
                try {
                    final List<App> loaded = query(app);
                    ui.post(new Runnable() {
                        @Override public void run() { show(loaded); }
                    });
                } catch (RuntimeException error) {
                    Log.w(TAG, "Cannot load apps", error);
                }
            }
        }.start();
    }

    /** Launcher apps, plus the default and selected ones (some have no launcher icon). */
    static List<App> query(Context context) {
        PackageManager pm = context.getPackageManager();
        Set<String> selected = saved(context);
        Set<String> names = new TreeSet<String>(selected);
        names.addAll(S26SpoofApps.defaults());
        Intent launcher = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER);
        for (ResolveInfo info : pm.queryIntentActivities(launcher, 0))
            if (info.activityInfo != null) names.add(info.activityInfo.packageName);
        List<App> result = new ArrayList<App>();
        for (String name : names) {
            try {
                ApplicationInfo info = pm.getApplicationInfo(name, 0);
                result.add(new App(name, info.loadLabel(pm), info.loadIcon(pm), selected.contains(name)));
            } catch (PackageManager.NameNotFoundException missing) {
                // Not installed on this ROM.
            }
        }
        final Collator collator = Collator.getInstance();
        Collections.sort(result, new Comparator<App>() {
            @Override public int compare(App a, App b) {
                if (a.on != b.on) return a.on ? -1 : 1;
                int order = collator.compare(a.label.toString(), b.label.toString());
                return order != 0 ? order : a.name.compareTo(b.name);
            }
        });
        return result;
    }

    final void show(List<App> loaded) {
        if (getActivity() == null) return;
        Preference apps = findPreference(KEY_APPS);
        if (!(apps instanceof PreferenceGroup)) return;
        PreferenceGroup group = (PreferenceGroup) apps;
        group.removeAll();
        Context context = getPrefContext();
        for (App app : loaded) {
            SecSwitchPreference row = new SecSwitchPreference(context);
            row.setKey(APP_PREFIX + app.name);
            row.setPersistent(false);
            row.setTitle(app.label);
            row.setIcon(app.icon);
            row.setChecked(app.on);
            row.setOnPreferenceChangeListener(this);
            group.addPreference(row);
        }
    }
}
