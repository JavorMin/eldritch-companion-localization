package reynier.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.util.Log;

/** Card gallery. Hooked from GUI.DeckGallery.onCreate; GUI.DiscardGallery inherits it. */
public final class CardFx {

    private CardFx() {
    }

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "CardFx.attach " + a.getClass().getSimpleName());
    }
}
