/* Copyright (c) 2027 ssch71
 * SPDX-License-Identifier: GPL-3.0-or-later */
package io.mesalabs.unica.battery;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import io.mesalabs.unica.utils.Utils;

/** Entry point of the monitor notification: forwards to the One UI Settings page. */
public final class BatteryActivity extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        startActivity(new Intent(Intent.ACTION_MAIN)
                .setClassName(this, "com.android.settings.SubSettings")
                .putExtra(":settings:show_fragment", "io.mesalabs.unica.battery.BatterySettingsFragment")
                .putExtra(":settings:show_fragment_title_resid", Utils.getResourceId("string", "unica_battery_title")));
        finish();
    }
}
