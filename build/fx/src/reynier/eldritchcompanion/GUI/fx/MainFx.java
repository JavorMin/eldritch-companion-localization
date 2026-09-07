package reynier.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.util.Log;

/** Main deck table. Hooked from GUI.EldritchCompanion.onCreate and .onResume. */
public final class MainFx {

    private MainFx() {
    }

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "MainFx.attach");
    }

    /** End of onResume: the activity has just rewritten its deck labels. */
    public static void resume(Activity a) {
        Log.i(Fx.TAG, "MainFx.resume");
    }
}
