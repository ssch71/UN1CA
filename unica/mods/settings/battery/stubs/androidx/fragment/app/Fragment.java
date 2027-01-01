// SPDX-License-Identifier: GPL-3.0-or-later
// Compile-only stub; the real class ships in SecSettings.
package androidx.fragment.app;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
public class Fragment {
    public android.content.Context getContext() { throw new RuntimeException(); }
    public final FragmentActivity getActivity() { throw new RuntimeException(); }
    public final ActivityResultLauncher registerForActivityResult(ActivityResultContract contract, ActivityResultCallback callback) { throw new RuntimeException(); }
    public void onCreate(android.os.Bundle state) {}
    public void onResume() {}
    public void onPause() {}
    public void onDestroy() {}
}
