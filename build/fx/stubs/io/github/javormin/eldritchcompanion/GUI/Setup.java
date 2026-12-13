package io.github.javormin.eldritchcompanion.GUI;

import android.app.Activity;
import android.view.View;

/**
 * Compile-only declaration of the members the fx layer calls on the real GUI.Setup. Never dexed:
 * build/fx_compile.ps1 compiles the stubs to a separate directory and only puts it on javac's
 * classpath, so the class the app already ships is the one that runs.
 */
public class Setup extends Activity {

    /** The activity's own Start handler, bound in activity_setup.xml by android:onClick. */
    public void startGame(View view) {
        throw new UnsupportedOperationException("stub");
    }
}
