package reynier.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.util.Log;

/** Expedition Deck screen. Hooked from GUI.RemoveExpedition.onCreate. */
public final class ExpeditionFx {

    private ExpeditionFx() {
    }

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "ExpeditionFx.attach");
    }
}
