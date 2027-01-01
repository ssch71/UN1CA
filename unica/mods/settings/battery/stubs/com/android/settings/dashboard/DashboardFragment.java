// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package com.android.settings.dashboard;
public abstract class DashboardFragment extends androidx.fragment.app.Fragment {
    public abstract String getLogTag();
    public abstract int getMetricsCategory();
    public abstract int getPreferenceScreenResId();
    public final android.content.Context getPrefContext() { throw new RuntimeException(); }
    public androidx.preference.Preference findPreference(CharSequence key) { throw new RuntimeException(); }
    public boolean onPreferenceTreeClick(androidx.preference.Preference preference) { throw new RuntimeException(); }
}
