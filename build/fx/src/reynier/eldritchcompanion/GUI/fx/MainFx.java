package reynier.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.util.Log;
import android.view.ViewGroup;

/** Main deck table. Hooked from GUI.EldritchCompanion.onCreate and .onResume. */
public final class MainFx {

    private MainFx() {
    }

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "MainFx.attach");
        if (Ui.irisPending) {
            Ui.irisPending = false;
            IrisView.open((ViewGroup) a.findViewById(android.R.id.content));
        }
    }

    /** End of onResume: the activity has just rewritten its deck labels. */
    public static void resume(Activity a) {
        Log.i(Fx.TAG, "MainFx.resume");
    }
}
