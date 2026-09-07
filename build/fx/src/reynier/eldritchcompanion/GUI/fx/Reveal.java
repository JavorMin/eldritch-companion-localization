package reynier.eldritchcompanion.GUI.fx;

import android.os.Handler;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * The language switch's arcane glyph reveal, driven over a screen's own text views.
 *
 * <p>Use it around whatever changes the strings: {@link #snap} records what is on screen, the
 * switch runs, {@link #play} resolves each view from the old string to the one it now holds.
 * The last frame sets the view's real {@code CharSequence} back, so a card's bold bracket tokens
 * survive a reveal that could only animate plain text.
 */
public final class Reveal {

    private static final int FRAME_MS = 30;
    private static final int GLYPH = 0xcc9184d9;          // accent at 80%, the design's lead band

    private final List<TextView> views = new ArrayList<TextView>();
    private final List<CharSequence> before = new ArrayList<CharSequence>();
    private final List<CharSequence> after = new ArrayList<CharSequence>();
    private final Random rnd = new Random();
    private boolean stopped;

    /** Record every visible, non-empty text view under {@code root}. */
    public void snap(View root) {
        if (root instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) root;
            for (int i = 0; i < g.getChildCount(); i++) {
                snap(g.getChildAt(i));
            }
            return;
        }
        if (root instanceof TextView && root.getVisibility() == View.VISIBLE) {
            TextView t = (TextView) root;
            if (t.getText() != null && t.getText().length() > 0) {
                views.add(t);
                before.add(t.getText());
            }
        }
    }

    /**
     * Resolve every snapped view from its old string to the one it holds now.
     *
     * @param frames   19 for a language switch, 12 for the terms toggle
     * @param keepSame true to leave strings that did not change alone (the terms toggle only
     *                 re-renders what it altered; a language switch cycles everything)
     */
    public void play(int frames, final boolean keepSame) {
        if (views.isEmpty()) {
            return;
        }
        for (TextView v : views) {
            after.add(v.getText());
        }
        if (Ui.reducedMotion(views.get(0).getContext())) {
            return;                                  // the views already hold the new strings
        }
        final int total = frames;
        final Handler handler = new Handler();
        for (TextView v : views) {
            v.setShadowLayer(Ui.dp(v.getContext(), 6), 0, 0, 0x669184d9);
        }
        handler.post(new Runnable() {
            private int frame;

            @Override
            public void run() {
                if (stopped) {
                    return;
                }
                if (frame >= total) {
                    settle();
                    return;
                }
                for (int i = 0; i < views.size(); i++) {
                    views.get(i).setText(frame(before.get(i), after.get(i),
                            frame / (float) total, keepSame));
                }
                frame++;
                handler.postDelayed(this, FRAME_MS);
            }
        });
    }

    /**
     * End the reveal now, on the strings it was resolving towards.
     *
     * <p>Two reveals over the same views race - the terms toggle is 12 frames where a language
     * switch is 19, so one started later can finish first and then be overwritten by the older
     * one's stale target. A new switch stops the one in flight before it snapshots.
     */
    public void stop() {
        if (!stopped && !after.isEmpty()) {
            settle();
        }
        stopped = true;
    }

    private void settle() {
        stopped = true;
        for (int i = 0; i < views.size(); i++) {
            views.get(i).setText(after.get(i));
            views.get(i).setShadowLayer(0, 0, 0, 0);
        }
    }

    private CharSequence frame(CharSequence from, CharSequence to, float p, boolean keepSame) {
        Fx.Frame f = Fx.morph(from.toString(), to.toString(), p, keepSame, rnd);
        SpannableString s = new SpannableString(f.text);
        for (int i = 0; i + 1 < f.bands.length; i += 2) {
            s.setSpan(new ForegroundColorSpan(GLYPH), f.bands[i], f.bands[i + 1],
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return s;
    }
}
