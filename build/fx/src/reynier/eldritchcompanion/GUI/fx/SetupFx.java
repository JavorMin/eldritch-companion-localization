package reynier.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.util.Log;

/** Setup screen. Hooked from GUI.Setup.onCreate, after setContentView. */
public final class SetupFx {

    private SetupFx() {
    }

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "SetupFx.attach");
    }
}
