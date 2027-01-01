/* Copyright (c) 2027 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.battery;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.preference.ListPreference;
import androidx.preference.Preference;
import androidx.preference.TwoStatePreference;
import com.android.settings.dashboard.DashboardFragment;
import io.mesalabs.unica.utils.Utils;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** Battery Saving, built from stock One UI preferences. Changes are saved as they are made. */
public class BatterySettingsFragment extends DashboardFragment implements Preference.OnPreferenceChangeListener {
    private static final String PREFIX = "unica_battery_";
    private static final String CONTROL = PREFIX + "control_";
    private static final String UNCHANGED = "unchanged";
    private static final String[] SWITCHES = {"screenOffOnly", "protectActivity", "pauseCharging"};
    private static final int[] DELAYS = {60, 120, 180, 300};
    private static final int[] RECHECKS = {120, 300, 600};
    /** Every control id the saved configuration accepts; each has a hidden row in the XML. */
    private static final String[] CONTROLS = {
        "cpu_policy0", "cpu_policy1", "cpu_policy2", "cpu_policy3", "cpu_policy4", "cpu_policy5",
        "cpu_policy6", "cpu_policy7", "cpu_policy8", "cpu_policy9", "gpu", "swappiness",
        "window_animation", "transition_animation", "animator", "timeout", "wifi_scan", "ble_scan", "sync"
    };

    private ActivityResultLauncher importer, exporter;
    /** Written by the worker, read on the main thread. */
    private volatile JSONObject config;
    private volatile JSONArray caps;
    private int pending;
    /** The feature is being turned on or off. */
    private boolean switching;

    @Override public final String getLogTag() { return "BatterySettings"; }

    @Override public final int getMetricsCategory() { return 0x2e8; }

    @Override public final int getPreferenceScreenResId() { return Utils.getResourceId("xml", "unica_battery_settings"); }

    @Override public final void onCreate(Bundle state) {
        super.onCreate(state);
        importer = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(),
                result -> picked((ActivityResult) result, true));
        exporter = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(),
                result -> picked((ActivityResult) result, false));
        listen("main");
        listen("delay");
        listen("recheck");
        for (String name : SWITCHES) listen(name);
        for (String id : CONTROLS) {
            listen("control_" + id);
            row("control_" + id).setVisible(false);
        }
        row("error").setVisible(false);
    }

    @Override public final void onResume() {
        super.onResume();
        load(false);
    }

    private Preference row(String name) { return findPreference(PREFIX + name); }

    private void listen(String name) { row(name).setOnPreferenceChangeListener(this); }

    private String text(String name) { return BatteryStore.text(getContext(), PREFIX + name); }

    // ------------------------------------------------------------------ worker

    private void load(final boolean recover) {
        final Context app = app();
        if (app == null) return;
        if (config == null) BatteryStore.lastError = "";
        start();
        BatteryStore.read(app, () -> read(app, recover), this::finish);
    }

    private void read(Context app, boolean recover) throws Exception {
        synchronized (AutoRestrict.class) {
            if (recover || !AutoRestrict.config(app).exists()) AutoRestrict.restoreLegacy(app);
            config = AutoRestrict.load(app);
            if (caps == null) caps = new BatteryEngine(app).execute("probe", null).getJSONArray("capabilities");
        }
    }

    private void change(final BatteryStore.Edit edit) {
        final Context app = app();
        if (app == null) return;
        start();
        BatteryStore.update(app, edit, () -> reload(app));
    }

    /** Show what was really saved, also after a failure. */
    private void reload(final Context app) {
        BatteryStore.read(app, () -> read(app, false), this::finish);
    }

    private Context app() {
        Context context = getContext();
        return context == null ? null : context.getApplicationContext();
    }

    private void start() {
        pending++;
        refresh();
    }

    private void finish() {
        pending--;
        if (pending == 0) switching = false;
        // Later changes are still queued: redrawing now would flip their rows back.
        if (pending == 0 && getActivity() != null) refresh();
    }

    // ------------------------------------------------------------------ rows

    private void refresh() {
        JSONObject now = config;
        boolean on = now != null && now.optBoolean("enabled");
        // Saving while off is instant; applying to a running monitor is not.
        boolean applying = pending > 0 && (on || switching);
        boolean usable = now != null && !applying;
        Preference main = row("main");
        main.setEnabled(now != null && pending == 0);
        main.setSummary(text(now == null ? (pending > 0 ? "loading" : "unavailable")
                : applying ? "applying" : on ? "on_summary" : "off_summary"));
        Preference error = row("error");
        error.setVisible(pending == 0 && !BatteryStore.lastError.isEmpty());
        for (String name : new String[] {"apps", "killApps", "disabledApps", "delay", "recheck", "export", "import", "restore"})
            row(name).setEnabled(usable);
        for (String name : SWITCHES) row(name).setEnabled(usable);
        for (String id : CONTROLS) row("control_" + id).setEnabled(usable);
        if (now == null || pending > 0) return;

        ((TwoStatePreference) main).setChecked(on);
        for (String name : SWITCHES) ((TwoStatePreference) row(name)).setChecked(now.optBoolean(name));
        row("apps").setSummary(count(now, "apps", "apps_summary"));
        row("killApps").setSummary(count(now, "killApps", "killApps_summary"));
        row("disabledApps").setSummary(count(now, "disabledApps", "disabledApps_summary"));
        seconds("delay", DELAYS, now.optInt("delay"));
        seconds("recheck", RECHECKS, now.optInt("recheck"));
        controls(now.optJSONObject("controls"));
    }

    private String count(JSONObject now, String list, String empty) {
        JSONArray names = now.optJSONArray(list);
        int size = names == null ? 0 : names.length();
        return size == 0 ? text(empty) : String.format(Locale.getDefault(), text("selected"), size);
    }

    private void seconds(String name, int[] choices, int saved) {
        List<String> values = new ArrayList<String>(), labels = new ArrayList<String>();
        for (int choice : choices) values.add(Integer.toString(choice));
        // An imported configuration may hold any value.
        if (!values.contains(Integer.toString(saved))) values.add(Integer.toString(saved));
        for (String value : values) labels.add(duration(Integer.parseInt(value)));
        fill((ListPreference) row(name), labels, values, Integer.toString(saved));
    }

    private String duration(int seconds) {
        boolean minutes = seconds % 60 == 0;
        return String.format(Locale.getDefault(), text(minutes ? "minutes" : "seconds"), minutes ? seconds / 60 : seconds);
    }

    private static void fill(ListPreference list, List<String> labels, List<String> values, String picked) {
        list.mEntryValues = values.toArray(new CharSequence[0]);
        list.setEntries(labels.toArray(new CharSequence[0]));
        list.setValue(picked);
    }

    private void controls(JSONObject saved) {
        JSONArray found = caps;
        if (found == null) return;
        for (int i = 0; i < found.length(); i++) {
            JSONObject cap = found.optJSONObject(i);
            String id = cap == null ? "" : cap.optString("id");
            Preference row = row("control_" + id);
            JSONArray offered = cap == null ? null : cap.optJSONArray("values");
            if (!(row instanceof ListPreference) || offered == null || !cap.optBoolean("supported")) continue;
            List<String> values = new ArrayList<String>(), labels = new ArrayList<String>();
            values.add(UNCHANGED);
            for (int j = 0; j < offered.length(); j++) values.add(offered.optString(j));
            String picked = saved == null ? UNCHANGED : saved.optString(id, UNCHANGED);
            if (!values.contains(picked)) values.add(picked);
            for (String value : values) labels.add(label(id, value));
            row.setTitle(cap.optString("label"));
            fill((ListPreference) row, labels, values, picked);
            row.setVisible(true);
        }
    }

    /** Raw kernel and settings values are hard to read: show MHz, seconds and on/off instead. */
    private String label(String id, String value) {
        if (UNCHANGED.equals(value)) return text("unchanged");
        try {
            if (id.startsWith("cpu_policy")) return Math.round(Long.parseLong(value) / 1000.0) + " MHz";
            if (id.equals("gpu")) return Math.round(Long.parseLong(value) / 1000000.0) + " MHz";
            if (id.equals("timeout")) return duration(Integer.parseInt(value) / 1000);
        } catch (NumberFormatException other) {
            return value;
        }
        if (id.endsWith("_scan") || id.equals("sync")) return text("0".equals(value) ? "turn_off" : "turn_on");
        if (id.endsWith("_animation") || id.equals("animator")) return "0".equals(value) ? text("turn_off") : value + "x";
        return value;
    }

    // ------------------------------------------------------------------ actions

    @Override public final boolean onPreferenceChange(Preference preference, final Object value) {
        String key = preference.getKey();
        if (key == null || !key.startsWith(PREFIX) || config == null || getActivity() == null) return false;
        final String name = key.substring(PREFIX.length());
        if (name.equals("main")) {
            final boolean on = Boolean.TRUE.equals(value);
            confirm(on ? "enable_title" : "disable_title", on ? "enable_message" : "disable_message",
                    on ? "turn_on" : "turn_off", () -> {
                switching = true;
                change(next -> next.put("enabled", on));
            });
            return false; // The switch moves when the change is applied.
        }
        if (name.equals("protectActivity") && Boolean.FALSE.equals(value)) {
            confirm("protect_title", "protect_message", "turn_off", () -> change(next -> next.put(name, false)));
            return false;
        }
        if (name.equals("delay") || name.equals("recheck")) {
            final int seconds = Integer.parseInt(value.toString());
            change(next -> next.put(name, seconds));
        } else if (name.startsWith("control_")) {
            final String id = name.substring("control_".length());
            change(next -> {
                JSONObject controls = next.getJSONObject("controls");
                if (UNCHANGED.equals(value)) controls.remove(id); else controls.put(id, value.toString());
            });
        } else {
            change(next -> next.put(name, Boolean.TRUE.equals(value)));
        }
        return true;
    }

    @Override public final boolean onPreferenceTreeClick(Preference preference) {
        String key = preference.getKey();
        if ((PREFIX + "error").equals(key)) {
            AlertDialog.Builder dialog = new AlertDialog.Builder(getActivity()).setTitle(text("error_title"))
                    .setMessage(BatteryStore.lastError).setNegativeButton(text("close"), null);
            // Nothing could be loaded: clear leftovers of an interrupted run, then try again.
            if (config == null) dialog.setPositiveButton(text("retry"), (shown, which) -> load(true));
            dialog.show();
        } else if ((PREFIX + "restore").equals(key)) {
            confirm("disable_title", "disable_message", "restore_action", this::restore);
        } else if ((PREFIX + "export").equals(key)) {
            pick(exporter, new Intent(Intent.ACTION_CREATE_DOCUMENT).putExtra(Intent.EXTRA_TITLE, "AutoRestrict45.json"));
        } else if ((PREFIX + "import").equals(key)) {
            pick(importer, new Intent(Intent.ACTION_OPEN_DOCUMENT));
        } else {
            return super.onPreferenceTreeClick(preference);
        }
        return true;
    }

    private void confirm(String title, String message, String action, final Runnable accepted) {
        new AlertDialog.Builder(getActivity()).setTitle(text(title)).setMessage(text(message))
                .setPositiveButton(text(action), (dialog, which) -> accepted.run())
                .setNegativeButton(text("cancel"), null).show();
    }

    /** Runs the full restore even when the feature is already off, so a failed one can be repeated. */
    private void restore() {
        final Context app = app();
        if (app == null) return;
        switching = true;
        start();
        BatteryStore.run(app, () -> {
            synchronized (AutoRestrict.class) {
                AutoRestrict.apply(app, AutoRestrict.load(app).put("enabled", false));
            }
        }, () -> reload(app));
    }

    private void pick(ActivityResultLauncher launcher, Intent intent) {
        try {
            launcher.launch(intent.addCategory(Intent.CATEGORY_OPENABLE).setType("application/json"));
        } catch (RuntimeException missing) {
            toast(getContext(), "no_picker");
        }
    }

    private void picked(ActivityResult result, final boolean load) {
        final Context app = app();
        if (app == null || result.mResultCode != Activity.RESULT_OK || result.mData == null) return;
        final Uri uri = result.mData.getData();
        if (uri == null) return;
        start();
        BatteryStore.run(app, () -> {
            if (load) importFrom(app, uri); else exportTo(app, uri);
        }, () -> {
            if (BatteryStore.lastError.isEmpty()) toast(app, load ? "imported" : "exported");
            reload(app);
        });
    }

    private static void toast(Context context, String name) {
        Toast.makeText(context, BatteryStore.text(context, PREFIX + name), Toast.LENGTH_SHORT).show();
    }

    private static void exportTo(Context app, Uri uri) throws Exception {
        String json = AutoRestrict.load(app).toString(2);
        try (OutputStream out = app.getContentResolver().openOutputStream(uri, "wt")) {
            if (out == null) throw new IOException("Cannot open the selected file");
            out.write(json.getBytes("UTF-8"));
        }
    }

    private static void importFrom(Context app, Uri uri) throws Exception {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try (InputStream in = app.getContentResolver().openInputStream(uri)) {
            if (in == null) throw new IOException("Cannot open the selected file");
            byte[] buffer = new byte[4096];
            for (int read; (read = in.read(buffer)) != -1; ) {
                if (bytes.size() + read > 65536) throw new IOException("Configuration exceeds 64 KB");
                bytes.write(buffer, 0, read);
            }
        }
        JSONObject next = AutoProfile.validate(new JSONObject(bytes.toString("UTF-8")));
        AutoRestrict.apply(app, next.put("enabled", false));
    }
}
