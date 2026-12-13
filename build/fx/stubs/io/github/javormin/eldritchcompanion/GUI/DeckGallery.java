package io.github.javormin.eldritchcompanion.GUI;

import android.app.Activity;
import android.view.View;

/**
 * Compile-only declaration of the members the fx layer calls on the real GUI.DeckGallery (and on
 * GUI.DiscardGallery, which extends it). Never dexed - see the note on GUI.Setup.
 *
 * <p>These four are the footer's own {@code android:onClick} handlers. The card screen replaces
 * the footer's listeners so it can snapshot the strings for the glyph reveal, so it has to be able
 * to call them itself.
 */
public class DeckGallery extends Activity {

    public void setLangEn(View view) {
        throw new UnsupportedOperationException("stub");
    }

    public void setLangRu(View view) {
        throw new UnsupportedOperationException("stub");
    }

    public void setLangBg(View view) {
        throw new UnsupportedOperationException("stub");
    }

    /** Flips the localized/English skill terms and re-renders every live card fragment. */
    public void setGlossaryToggle(View view) {
        throw new UnsupportedOperationException("stub");
    }
}
