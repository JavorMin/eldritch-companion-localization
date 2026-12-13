package io.github.javormin.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.PaintDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import io.github.javormin.eldritchcompanion.Config;

/**
 * The End game confirmation: a full-screen overlay on Main over the night sky, with the Ancient
 * One's art in a top band, the launcher icon, the warning and the two actions. On a tablet on its
 * side the band runs down the left and the question is centred on the sky beside it.
 *
 * <p>It only asks the question - {@code onConfirm} is Main's own end-game action - and closes the
 * iris before running it, so the black is already covering the screen when Main finishes and
 * Setup, which was underneath all along, opens its own iris.
 */
public final class EndView extends FrameLayout {

    // The design's danger button: text #ff7a7a, border #e0282f, fill rgba(179,18,27,.12).
    private static final int DANGER_TEXT = 0xffff7a7a;
    private static final int DANGER_BORDER = 0xffe0282f;
    private static final int DANGER_FILL = 0x1fb3121b;

    private static final int BAND_WEIGHT = 42;

    // The launcher icon and the halo box drawn around it, and the design's 30 dp of the icon
    // that sits over the hero band. The margin is measured from the halo's edge, so it carries
    // the icon's inset inside the halo as well.
    private static final int ICON_DP = 44;
    private static final int HALO_DP = 68;
    private static final int ICON_OVERLAP_DP = 30;

    /** On its side a tablet gives the art this share of the width, beside the question. */
    private static final int SIDE_WEIGHT = 55;
    /** On a tablet the question and its buttons keep a column this wide. */
    private static final int COLUMN_DP = 400;

    private final Activity a;
    private final boolean reduced;
    private final boolean tablet, rail;
    private final Runnable onConfirm;

    /**
     * The overlay answers once. Ui.tap runs the confirm 170 ms after the click so the pulse ring
     * is seen, and Back, the X and a tap on the hero band all dismiss inside that window: without
     * this the game would be deleted after the user had already cancelled.
     */
    private boolean settled;

    /** Adds the overlay to the window's content view. */
    public static void show(Activity a, Runnable onConfirm) {
        ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
        EndView v = new EndView(a, onConfirm);
        content.addView(v, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        v.enter();
    }

    private EndView(Activity a, Runnable onConfirm) {
        super(a);
        this.a = a;
        this.reduced = Ui.reducedMotion(a);
        this.tablet = Ui.tablet(a);
        this.rail = Ui.landscape(a);
        this.onConfirm = onConfirm;
        setBackgroundColor(Ui.BG);
        setClickable(true);         // the deck table underneath must not take taps
        setClipChildren(false);
        build();
    }

    private int dp(float v) {
        return Ui.dp(a, v);
    }

    private static FrameLayout.LayoutParams cover() {
        return new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    private void build() {
        addView(new SkyView(a), cover());

        LinearLayout outer = new LinearLayout(a);
        outer.setOrientation(rail ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        outer.setWeightSum(100f);
        outer.setClipChildren(false);       // the launcher icon overlaps the band by 30 dp
        addView(outer, cover());

        View band = band();
        View body = body();
        if (rail) {
            // The band on its side: the art down the left, the question centred on the right.
            outer.addView(band, Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT, SIDE_WEIGHT));
            outer.addView(body, Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT,
                    100 - SIDE_WEIGHT));
        } else {
            outer.addView(band, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, BAND_WEIGHT));
            outer.addView(body, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0,
                    100 - BAND_WEIGHT));
        }
        // The X closes the overlay from the screen's corner, wherever the band sits.
        FrameLayout.LayoutParams xlp = new FrameLayout.LayoutParams(dp(tablet ? 44 : 36),
                dp(tablet ? 44 : 36), Gravity.TOP | Gravity.END);
        xlp.topMargin = dp(14);
        xlp.rightMargin = dp(12);
        addView(closeButton(), xlp);

        // Back is the same "changed my mind" as the X; without this it would finish Main.
        setFocusableInTouchMode(true);
        requestFocus();
        setOnKeyListener(new View.OnKeyListener() {
            @Override
            public boolean onKey(View v, int code, KeyEvent e) {
                if (code != KeyEvent.KEYCODE_BACK || e.getAction() != KeyEvent.ACTION_UP) {
                    return false;
                }
                close();
                return true;
            }
        });
    }

    // ---- hero band ----------------------------------------------------------------------------

    private View band() {
        FrameLayout band = new FrameLayout(a);
        Ui.CoverImageView art = new Ui.CoverImageView(a, 0.30f);
        art.setImageDrawable(Ui.drawable(a, "rd_ao_" + Fx.slug(Config.ANCIENT_ONE)));
        art.setAlpha(0.42f);
        Ui.lighten(art);
        band.addView(art, cover());

        View grad = new View(a);
        // On its side the art runs the full height, so it only darkens towards the foot.
        grad.setBackground(Ui.vGradient(rail
                ? new int[]{0x1a161826, 0x40161826, 0x99161826}
                : new int[]{0x1a161826, 0x59161826, 0xff161826}, new float[]{0f, 0.6f, 1f}));
        band.addView(grad, cover());
        if (rail) {
            View fade = new View(a);
            fade.setBackground(Ui.hFade());
            band.addView(fade, cover());
        }

        band.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                close();
            }
        });
        return band;
    }

    private View closeButton() {
        FrameLayout x = new FrameLayout(a);
        ImageView icon = new ImageView(a);
        icon.setImageDrawable(Ui.drawable(a, "rd_ic_close"));
        x.addView(icon, new FrameLayout.LayoutParams(dp(20), dp(20), Gravity.CENTER));
        x.setContentDescription(Ui.str(a, "rd_close"));
        Ui.tap(x, dp(8), 120, new Runnable() {
            @Override
            public void run() {
                close();
            }
        });
        return x;
    }

    // ---- content ------------------------------------------------------------------------------

    private View body() {
        LinearLayout col = new LinearLayout(a);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        // On its side the question sits on the night sky, beside the art rather than under it.
        col.setBackgroundColor(rail ? 0 : Ui.BG);
        // Both, or the icon is still cut at the padding box on its way up over the band.
        col.setClipChildren(false);
        col.setClipToPadding(false);
        col.setPadding(dp(24), dp(8), dp(24), dp(28));

        col.addView(launcherIcon(), gap(Ui.lp(dp(HALO_DP), dp(HALO_DP)),
                rail ? 0 : -(ICON_OVERLAP_DP + (HALO_DP - ICON_DP) / 2)));

        TextView kicker = Ui.kicker(a, Ui.str(a, "rd_ao_" + Fx.slug(Config.ANCIENT_ONE)),
                Ui.ACCENT_LIGHT);
        kicker.setGravity(Gravity.CENTER);
        col.addView(kicker, gap(wrap(), 14));

        TextView title = Ui.text(a, Ui.str(a, "rd_end_title"), tablet ? 44f : 32f, Ui.TEXT);
        title.setTypeface(Ui.caslon(a));
        title.setGravity(Gravity.CENTER);
        col.addView(title, gap(wrap(), 6));

        View rule = new View(a);
        rule.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{0x009184d9, Ui.ACCENT, 0x009184d9}));
        col.addView(rule, gap(Ui.lp(dp(tablet ? 160 : 140), dp(1)), 12));

        TextView body = Ui.text(a, Ui.str(a, "rd_end_body"), tablet ? 15f : 13f, Ui.TEXT2);
        body.setGravity(Gravity.CENTER);
        body.setLineSpacing(0f, 1.5f);
        body.setMaxWidth(dp(tablet ? 330 : 280));
        col.addView(body, gap(wrap(), 14));

        // The buttons sit at the foot of the screen, or right under the question on its side.
        col.addView(new View(a), rail ? Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(40))
                : Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        TextView end = button(Ui.str(a, "rd_end_confirm"), tablet ? 16f : 15f, DANGER_TEXT,
                DANGER_BORDER, DANGER_FILL);
        Ui.tap(end, dp(8), 170, new Runnable() {
            @Override
            public void run() {
                confirm();
            }
        });
        col.addView(end, gap(Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(tablet ? 50 : 46)), 0));

        TextView keep = button(Ui.str(a, "rd_end_cancel"), tablet ? 16f : 14f, Ui.TEXT,
                Ui.BORDER, 0);
        Ui.tap(keep, dp(8), 120, new Runnable() {
            @Override
            public void run() {
                close();
            }
        });
        col.addView(keep, gap(Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(tablet ? 48 : 44)), 8));
        if (!tablet) {
            return col;
        }
        // A tablet keeps the question and its buttons to a column, not the whole width.
        FrameLayout pane = new FrameLayout(a);
        pane.setBackgroundColor(rail ? 0 : Ui.BG);
        pane.setClipChildren(false);
        pane.addView(col, new FrameLayout.LayoutParams(dp(COLUMN_DP),
                rail ? ViewGroup.LayoutParams.WRAP_CONTENT : ViewGroup.LayoutParams.MATCH_PARENT,
                rail ? Gravity.CENTER : Gravity.CENTER_HORIZONTAL));
        return pane;
    }

    /** The launcher icon with the design's 12 dp accent halo, drawn behind it. */
    private View launcherIcon() {
        FrameLayout f = new FrameLayout(a);
        View glow = new View(a);
        glow.setBackground(halo());
        f.addView(glow, cover());
        ImageView icon = new ImageView(a);
        icon.setImageDrawable(a.getResources().getDrawable(a.getApplicationInfo().icon));
        f.addView(icon, new FrameLayout.LayoutParams(dp(ICON_DP), dp(ICON_DP), Gravity.CENTER));
        return f;
    }

    private static Drawable halo() {
        PaintDrawable d = new PaintDrawable();
        d.setShape(new android.graphics.drawable.shapes.OvalShape());
        d.setShaderFactory(new ShapeDrawable.ShaderFactory() {
            @Override
            public Shader resize(int w, int h) {
                return new RadialGradient(w / 2f, h / 2f, Math.max(1, Math.min(w, h) / 2f),
                        new int[]{0x669184d9, 0x1a9184d9, 0x009184d9},
                        new float[]{0f, 0.6f, 1f}, Shader.TileMode.CLAMP);
            }
        });
        return d;
    }

    private TextView button(String label, float sizeSp, int text, int border, int fill) {
        TextView t = Ui.text(a, label, sizeSp, text);
        t.setGravity(Gravity.CENTER);
        t.setBackground(Ui.rect(fill, border, dp(1), dp(8)));
        return t;
    }

    private LinearLayout.LayoutParams wrap() {
        return Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    private LinearLayout.LayoutParams gap(LinearLayout.LayoutParams lp, int topDp) {
        lp.topMargin = dp(topDp);
        lp.gravity = Gravity.CENTER_HORIZONTAL;
        return lp;
    }

    // ---- motion -------------------------------------------------------------------------------

    /** The design's screen change: fade and a 6 dp rise, 220 ms; a plain 150 ms fade if reduced. */
    private void enter() {
        setAlpha(0f);
        if (reduced) {
            animate().alpha(1f).setDuration(150).start();
            return;
        }
        setTranslationY(dp(6));
        animate().alpha(1f).translationY(0f).setDuration(220)
                .setInterpolator(new PathInterpolator(.2f, .8f, .2f, 1f)).start();
    }

    private void close() {
        if (settled) {
            return;
        }
        settled = true;
        animate().alpha(0f).setDuration(reduced ? 150 : 180)
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        Ui.detach(EndView.this);
                    }
                }).start();
    }

    /**
     * Iris to black, then Main's own end-game action - which deletes the saved game and finishes
     * to Setup. {@link Ui#endPending} is what tells Setup, on the way back up, to open an iris of
     * its own and fade its stars in.
     */
    private void confirm() {
        if (settled) {
            return;
        }
        settled = true;
        setOnKeyListener(null);         // no second thought once the iris is closing
        IrisView.close((ViewGroup) a.findViewById(android.R.id.content), new Runnable() {
            @Override
            public void run() {
                Ui.endPending = true;
                onConfirm.run();
                a.overridePendingTransition(0, 0);
            }
        });
    }

}
