/* Copyright (c) 2027 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.battery;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import com.android.settings.dashboard.DashboardFragment;
import io.mesalabs.unica.UnicaL10n;
import io.mesalabs.unica.utils.Utils;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Read-only battery reports and the action history of Battery Saving. */
public class BatteryDiagnosticsFragment extends DashboardFragment {
    private static final String PREFIX = "unica_battery_";
    private static final String REPORT = PREFIX + "report_";
    private static final String STATISTICS = "Battery statistics & consumers";
    private static final int[] DURATIONS = {30, 60, 300};

    private interface Collector { String collect() throws Exception; }

    private final List<String> sources = new ArrayList<String>();
    private ActivityResultLauncher exporter;
    private String report = "";
    private boolean busy;
    private volatile boolean cancelled;

    @Override public final String getLogTag() { return "BatteryDiagnostics"; }

    @Override public final int getMetricsCategory() { return 0x2e8; }

    @Override public final int getPreferenceScreenResId() { return Utils.getResourceId("xml", "unica_battery_diagnostics_settings"); }

    @Override public final void onCreate(Bundle state) {
        super.onCreate(state);
        exporter = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(),
                result -> export((ActivityResult) result));
        // AutoDiagnostics looks these names up; the history one is matched translated.
        sources.add("Action history");
        sources.add("Actual app restriction state");
        sources.add("Restoration issues");
        sources.addAll(AutoDiagnostics.COMMANDS.keySet());
        PreferenceGroup group = (PreferenceGroup) findPreference(PREFIX + "reports");
        for (int i = 0; i < sources.size(); i++) {
            Preference row = new Preference(getPrefContext());
            row.setKey(REPORT + i);
            row.setPersistent(false);
            row.setTitle(title(i));
            group.addPreference(row);
        }
        refresh();
    }

    @Override public final void onDestroy() {
        cancelled = true;
        super.onDestroy();
    }

    private String text(String name) { return BatteryStore.text(getContext(), PREFIX + name); }

    private String title(int index) {
        int id = Utils.getResourceId("string", REPORT + index);
        return id == 0 ? sources.get(index) : getContext().getString(id);
    }

    private void refresh() {
        for (int i = 0; i < sources.size(); i++) findPreference(REPORT + i).setEnabled(!busy);
        findPreference(PREFIX + "capture").setEnabled(!busy);
        findPreference(PREFIX + "clear").setEnabled(!busy);
        findPreference(PREFIX + "view_report").setEnabled(!busy && !report.isEmpty());
        findPreference(PREFIX + "export_report").setEnabled(!busy && !report.isEmpty());
    }

    @Override public final boolean onPreferenceTreeClick(Preference preference) {
        String key = preference.getKey();
        final Context app = getContext().getApplicationContext();
        if (key == null) return super.onPreferenceTreeClick(preference);
        if (key.startsWith(REPORT)) {
            final String source = sources.get(Integer.parseInt(key.substring(REPORT.length())));
            collect(() -> read(app, source), null);
        } else if (key.equals(PREFIX + "capture")) {
            String[] labels = new String[DURATIONS.length];
            for (int i = 0; i < labels.length; i++) {
                boolean minutes = DURATIONS[i] % 60 == 0;
                labels[i] = String.format(Locale.getDefault(), text(minutes ? "minutes" : "seconds"),
                        minutes ? DURATIONS[i] / 60 : DURATIONS[i]);
            }
            new AlertDialog.Builder(getActivity()).setTitle(text("capture_title"))
                    .setItems(labels, (dialog, which) -> capture(app, DURATIONS[which]))
                    .setNegativeButton(text("cancel"), null).show();
        } else if (key.equals(PREFIX + "view_report")) {
            show();
        } else if (key.equals(PREFIX + "export_report")) {
            try {
                exporter.launch(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                        .setType("text/plain").putExtra(Intent.EXTRA_TITLE, "AutoRestrict45-diagnostics.txt"));
            } catch (RuntimeException missing) {
                toast(app, "no_picker");
            }
        } else if (key.equals(PREFIX + "clear")) {
            new AlertDialog.Builder(getActivity()).setTitle(text("clear_title")).setMessage(text("clear_summary"))
                    .setPositiveButton(text("clear_action"), (dialog, which) -> clear(app))
                    .setNegativeButton(text("cancel"), null).show();
        } else {
            return super.onPreferenceTreeClick(preference);
        }
        return true;
    }

    private static String read(Context app, String source) throws Exception {
        return AutoDiagnostics.collect(app, source.equals("Action history") ? UnicaL10n.t(source) : source);
    }

    /** Uses its own thread: a capture takes minutes and must not hold up configuration changes. */
    private void collect(final Collector collector, final AlertDialog progress) {
        if (busy) return;
        busy = true;
        cancelled = false;
        refresh();
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            String text = null, error = null;
            try {
                text = collector.collect();
            } catch (Exception failed) {
                error = BatteryEngine.describe(failed);
            }
            final String collected = text, problem = error;
            ui.post(() -> {
                if (getActivity() == null) return;
                busy = false;
                if (progress != null) progress.dismiss();
                if (collected != null) report = collected;
                refresh();
                if (collected != null) show();
                else if (!cancelled) new AlertDialog.Builder(getActivity()).setTitle(text("error_title"))
                        .setMessage(problem).setPositiveButton(text("close"), null).show();
            });
        }, "BatteryDiagnostics").start();
    }

    private void capture(final Context app, final int seconds) {
        if (busy) return;
        AlertDialog progress = new AlertDialog.Builder(getActivity()).setTitle(text("capture_title"))
                .setMessage(String.format(Locale.getDefault(), text("capturing"), seconds))
                .setNegativeButton(text("cancel"), (dialog, which) -> cancelled = true)
                .setOnCancelListener(dialog -> cancelled = true).create();
        progress.setCanceledOnTouchOutside(false);
        progress.show();
        collect(() -> timed(app, seconds), progress);
    }

    private String timed(Context app, int seconds) throws Exception {
        String before = read(app, STATISTICS);
        StringBuilder details = new StringBuilder();
        for (String source : AutoDiagnostics.COMMANDS.keySet()) {
            check();
            if (source.equals(STATISTICS) || source.equals("System logs")) continue;
            try {
                details.append("\n=== ").append(source).append(" ===\n").append(read(app, source));
            } catch (Exception error) {
                details.append('\n').append(source).append(": ").append(BatteryEngine.describe(error));
            }
        }
        for (int i = 0; i < seconds; i++) {
            check();
            Thread.sleep(1000);
        }
        check();
        return "BEFORE\n" + before + "\nAFTER\n" + read(app, STATISTICS) + "\nDETAILS\n" + details
                + "\nCONFIGURATION\n" + AutoRestrict.load(app).toString(2)
                + "\nBUCKETS\n" + read(app, "Actual app restriction state")
                + "\nHISTORY\n" + read(app, "Action history");
    }

    private void check() throws IOException {
        if (cancelled) throw new IOException("Capture cancelled");
    }

    private void show() {
        final Activity activity = getActivity();
        if (activity == null) return;
        final String all = report;
        int side = Math.round(24 * activity.getResources().getDisplayMetrics().density);
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(side, 0, side, 0);
        EditText filter = new EditText(activity);
        filter.setSingleLine();
        filter.setHint(text("filter"));
        box.addView(filter);
        final TextView body = new TextView(activity);
        body.setTextSize(12);
        body.setTextIsSelectable(true);
        body.setText(all);
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(body);
        box.addView(scroll, new LinearLayout.LayoutParams(-1, side * 15));
        filter.addTextChangedListener(new TextWatcher() {
            @Override public void afterTextChanged(Editable value) {}
            @Override public void beforeTextChanged(CharSequence value, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence value, int start, int before, int count) {
                String wanted = value.toString().toLowerCase(Locale.ROOT);
                StringBuilder kept = new StringBuilder();
                for (String line : all.split("\n"))
                    if (line.toLowerCase(Locale.ROOT).contains(wanted)) kept.append(line).append('\n');
                body.setText(kept);
            }
        });
        new AlertDialog.Builder(activity).setTitle(text("report_title")).setView(box)
                .setPositiveButton(text("close"), null)
                .setNeutralButton(text("copy"), (dialog, which) ->
                        activity.getSystemService(ClipboardManager.class)
                                .setPrimaryClip(ClipData.newPlainText("AutoRestrict45 diagnostics", body.getText())))
                .show();
    }

    private void export(ActivityResult result) {
        final Context app = getContext() == null ? null : getContext().getApplicationContext();
        if (app == null || result.mResultCode != Activity.RESULT_OK || result.mData == null) return;
        final Uri uri = result.mData.getData();
        final String text = report;
        if (uri == null || text.isEmpty()) return;
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            boolean saved = false;
            try (OutputStream out = app.getContentResolver().openOutputStream(uri, "wt")) {
                out.write(text.getBytes("UTF-8"));
                saved = true;
            } catch (Exception error) {
                AutoRestrict.log(app, BatteryEngine.describe(error));
            }
            final String message = saved ? "exported" : "export_failed";
            ui.post(() -> toast(app, message));
        }, "BatteryReportExport").start();
    }

    private void clear(final Context app) {
        new Thread(() -> {
            synchronized (AutoRestrict.class) {
                try {
                    AutoRestrict.dir(app).mkdirs();
                    BatteryEngine.atomic(new File(AutoRestrict.dir(app), "autorestrict45.log"), "");
                } catch (Exception error) {
                    AutoRestrict.log(app, BatteryEngine.describe(error));
                }
            }
        }, "BatteryHistoryClear").start();
    }

    private static void toast(Context app, String name) {
        Toast.makeText(app, BatteryStore.text(app, PREFIX + name), Toast.LENGTH_SHORT).show();
    }
}
