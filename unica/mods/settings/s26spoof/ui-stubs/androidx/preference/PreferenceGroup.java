package androidx.preference;
public abstract class PreferenceGroup extends Preference {
    public PreferenceGroup(android.content.Context context) { super(context); }
    public boolean addPreference(Preference preference) { throw new RuntimeException(); }
    public Preference getPreference(int index) { throw new RuntimeException(); }
    public int getPreferenceCount() { throw new RuntimeException(); }
    public void removeAll() {}
}
