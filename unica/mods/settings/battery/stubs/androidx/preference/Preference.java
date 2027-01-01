// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package androidx.preference;
public class Preference {
    public interface OnPreferenceChangeListener { boolean onPreferenceChange(Preference preference, Object value); }
    public Preference(android.content.Context context) {}
    public String getKey() { throw new RuntimeException(); }
    public void setKey(String key) {}
    public void setTitle(CharSequence title) {}
    public void setSummary(CharSequence summary) {}
    public void setIcon(android.graphics.drawable.Drawable icon) {}
    public void setEnabled(boolean enabled) {}
    public final void setVisible(boolean visible) {}
    public void setPersistent(boolean persistent) {}
    public void setOnPreferenceChangeListener(OnPreferenceChangeListener listener) {}
}
