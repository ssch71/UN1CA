// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package androidx.preference;
public abstract class PreferenceGroup extends Preference {
    public PreferenceGroup(android.content.Context context) { super(context); }
    public boolean addPreference(Preference preference) { throw new RuntimeException(); }
    public int getPreferenceCount() { throw new RuntimeException(); }
    public void removeAll() {}
}
