package io.github.javormin.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.PaintDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Design tokens and the view plumbing the per-screen fx classes share. */
public final class Ui {

    // Nocturne chrome (design README, "Design tokens").
    public static final int BG = 0xff161826;
    public static final int BORDER = 0xff3f424d;
    public static final int TEXT = 0xffe9e9ed;
    public static final int TEXT2 = 0xffb2b6ca;
    public static final int MUTED = 0xff9397ab;
    public static final int ACCENT = 0xff9184d9;
    public static final int ACCENT_LIGHT = 0xffb5abfc;
    public static final int ACCENT_TINT = 0x1f9184d9;
    public static final int SEG_ACTIVE = 0xff423a6a;
    public static final int SEG_TEXT = 0xfff5f4ff;

    /** Set by Setup when Start closed the iris, read once by Main so it can open one. */
    public static boolean irisPending;

    /** Set by the End game overlay, read once by Setup so it can open an iris and its stars. */
    public static boolean endPending;

    private static Typeface caslon;

    private Ui() {
    }

    public static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    /** The display face, from the asset the app already ships. */
    public static Typeface caslon(Context c) {
        if (caslon == null) {
            caslon = Typeface.createFromAsset(c.getAssets(), "fonts/se-caslon-ant.ttf");
        }
        return caslon;
    }

    // ---- tablets ------------------------------------------------------------------------------

    /** 600 dp on the short side: the platform's own sw600dp tablet line. */
    public static boolean tablet(Context c) {
        return c.getResources().getConfiguration().smallestScreenWidthDp >= 600;
    }

    /** A tablet on its side: the screens split into a side panel and a content pane. */
    public static boolean landscape(Context c) {
        android.content.res.Configuration cfg = c.getResources().getConfiguration();
        return tablet(c) && cfg.screenWidthDp > cfg.screenHeightDp;
    }

    /**
     * Phones stay portrait; tablets turn with the device. The manifest leaves orientation open
     * (build/redesign_apply.py), so each screen locks a phone here. A rotation recreates the
     * activity and the screen is built again for the new shape - none of them holds game state.
     */
    public static void orient(Activity a) {
        if (!tablet(a)) {
            a.setRequestedOrientation(
                    android.content.pm.ActivityInfo.SCREEN_ORIENTATION_PORTRAIT);
        }
    }

    /** The side panel's art fading into the content pane on its right. */
    public static Drawable hFade() {
        return new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{0x00161826, 0x00161826, 0xe6161826});
    }

    /** True when the user has turned animations off in system settings. */
    public static boolean reducedMotion(Context c) {
        return Settings.Global.getFloat(c.getContentResolver(),
                Settings.Global.ANIMATOR_DURATION_SCALE, 1f) == 0f;
    }

    public static int resId(Context c, String type, String name) {
        return c.getResources().getIdentifier(name, type, c.getPackageName());
    }

    /**
     * Localized string by name. build/redesign_apply.py merges every rd_ string into each tree
     * alongside this smali, so a miss is a build error - it throws rather than quietly showing
     * English in a Russian or Bulgarian app.
     */
    public static String str(Context c, String name) {
        return c.getString(resId(c, "string", name));
    }

    public static Drawable drawable(Context c, String name) {
        int id = resId(c, "drawable", name);
        return id == 0 ? null : c.getResources().getDrawable(id);
    }

    // ---- shapes -------------------------------------------------------------------------------

    public static GradientDrawable rect(int fill, int stroke, int strokePx, int radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setColor(fill);
        d.setCornerRadius(radiusPx);
        if (strokePx > 0) {
            d.setStroke(strokePx, stroke);
        }
        return d;
    }

    public static GradientDrawable oval(int fill, int stroke, int strokePx) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        d.setColor(fill);
        if (strokePx > 0) {
            d.setStroke(strokePx, stroke);
        }
        return d;
    }

    /**
     * A top-to-bottom gradient with explicit stops. GradientDrawable only spaces its colours
     * evenly before API 29, and the design's overlays are not evenly spaced.
     */
    public static Drawable vGradient(final int[] colors, final float[] stops) {
        return vGradient(colors, stops, 0);
    }

    /** As above, rounded: the deck tile's overlays have to follow the card's corners. */
    public static Drawable vGradient(final int[] colors, final float[] stops, float radiusPx) {
        PaintDrawable d = new PaintDrawable();
        // A PaintDrawable with no shape drops the shader and paints flat black, so radius 0 keeps
        // the plain RectShape rather than going through setCornerRadius(0).
        if (radiusPx > 0) {
            d.setCornerRadius(radiusPx);
        } else {
            d.setShape(new android.graphics.drawable.shapes.RectShape());
        }
        d.setShaderFactory(new ShapeDrawable.ShaderFactory() {
            @Override
            public Shader resize(int w, int h) {
                return new LinearGradient(0, 0, 0, h, colors, stops, Shader.TileMode.CLAMP);
            }
        });
        return d;
    }

    /** The deck tile's 4 dp colour edge: rounded on the left, square where the card continues. */
    public static Drawable leftEdge(int color, float radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadii(new float[]{radiusPx, radiusPx, 0, 0, 0, 0, radiusPx, radiusPx});
        return d;
    }

    // ---- views --------------------------------------------------------------------------------

    public static TextView text(Context c, String s, float sizeSp, int color) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        t.setTextColor(color);
        t.setIncludeFontPadding(false);
        return t;
    }

    /** A 10sp uppercase tracked kicker: the design's section label. */
    public static TextView kicker(Context c, String s, int color) {
        TextView t = text(c, upper(c, s), 10f, color);
        t.setLetterSpacing(0.1f);
        return t;
    }

    /** Uppercased in the app's current language, not the device's. */
    public static String upper(Context c, String s) {
        return s.toUpperCase(c.getResources().getConfiguration().locale);
    }

    public static LinearLayout row(Context c) {
        LinearLayout l = new LinearLayout(c);
        l.setOrientation(LinearLayout.HORIZONTAL);
        l.setGravity(android.view.Gravity.CENTER_VERTICAL);
        return l;
    }

    public static LinearLayout.LayoutParams lp(int w, int h) {
        return new LinearLayout.LayoutParams(w, h);
    }

    public static LinearLayout.LayoutParams lp(int w, int h, float weight) {
        return new LinearLayout.LayoutParams(w, h, weight);
    }

    /**
     * The EN / RU / BG segmented control, on every screen of the merged app.
     * LangHelper.styleFooter disables the active language, which is how the active option is read.
     */
    public static void segmented(ViewGroup footer) {
        Context c = footer.getContext();
        footer.setBackground(rect(0, BORDER, dp(c, 1), dp(c, 8)));
        footer.setPadding(dp(c, 2), dp(c, 2), dp(c, 2), dp(c, 2));
        for (int i = 0; i < footer.getChildCount(); i++) {
            android.widget.Button b = (android.widget.Button) footer.getChildAt(i);
            boolean active = !b.isEnabled();
            b.setBackground(active ? rect(SEG_ACTIVE, 0, 0, dp(c, 6)) : null);
            b.setTextColor(active ? SEG_TEXT : TEXT);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            b.setAllCaps(false);
            b.setPadding(0, 0, 0, 0);
            b.setMinWidth(0);
            b.setMinHeight(0);
        }
        footer.requestLayout();
    }

    /** Round the view to a circle (portraits, map thumbnails). */
    public static void circle(View v) {
        v.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View view, Outline outline) {
                outline.setOval(0, 0, view.getWidth(), view.getHeight());
            }
        });
        v.setClipToOutline(true);
    }

    /** Round the view to a rounded rectangle (the deck tile's art). */
    public static void round(View v, final float radiusPx) {
        v.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), radiusPx);
            }
        });
        v.setClipToOutline(true);
    }

    /**
     * The design's tap: press squashes to .96 and brightens, release sends an accent pulse ring
     * outwards, and the action runs {@code delayMs} after the click so the ring is seen first.
     *
     * <p>The ring is added to the window's content view rather than to {@code v}, so it can grow
     * past the view's bounds whatever the view is nested in.
     */
    public static void tap(final View v, final float radiusPx, final int delayMs,
                           final Runnable action) {
        final boolean reduced = reducedMotion(v.getContext());
        v.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, android.view.MotionEvent e) {
                int what = e.getActionMasked();
                if (!reduced && what == android.view.MotionEvent.ACTION_DOWN) {
                    press(v, true);
                } else if (what == android.view.MotionEvent.ACTION_UP
                        || what == android.view.MotionEvent.ACTION_CANCEL) {
                    press(v, false);
                }
                return false;               // the click listener below still fires
            }
        });
        // The action is delayed, so without this a double tap runs it twice - two card screens,
        // two End game overlays stacked on the deck table.
        final boolean[] pending = new boolean[1];
        v.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                if (reduced) {
                    action.run();
                    return;
                }
                if (pending[0]) {
                    return;
                }
                pending[0] = true;
                ring(v, radiusPx);
                v.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        pending[0] = false;
                        action.run();
                    }
                }, delayMs);
            }
        });
    }

    private static void press(View v, boolean down) {
        // animate() is one animator per view and its delay is sticky, so without this reset the
        // press would still be waiting out the deal-in stagger the grid left on the tile.
        v.animate().setStartDelay(0).setInterpolator(null)
                .scaleX(down ? 0.96f : 1f).scaleY(down ? 0.96f : 1f).setDuration(120).start();
        if (!down) {
            v.setLayerType(View.LAYER_TYPE_NONE, null);
            return;
        }
        Paint p = new Paint();
        p.setColorFilter(new android.graphics.ColorMatrixColorFilter(new float[]{
                1.12f, 0, 0, 0, 0, 0, 1.12f, 0, 0, 0, 0, 0, 1.12f, 0, 0, 0, 0, 0, 1, 0}));
        v.setLayerType(View.LAYER_TYPE_HARDWARE, p);
    }

    /** {@code box-shadow 0 0 0 0 accent55 -> 0 0 0 14dp transparent}, 450 ms. */
    static void ring(View v, float radiusPx) {
        Context c = v.getContext();
        View root = v.getRootView().findViewById(android.R.id.content);
        if (!(root instanceof FrameLayout) || v.getWidth() == 0) {
            return;
        }
        final FrameLayout host = (FrameLayout) root;
        int[] at = new int[2], origin = new int[2];
        v.getLocationInWindow(at);
        host.getLocationInWindow(origin);

        final View r = new View(c);
        r.setBackground(rect(0, 0x8c9184d9, dp(c, 2), Math.round(radiusPx)));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(v.getWidth(), v.getHeight());
        lp.leftMargin = at[0] - origin[0];
        lp.topMargin = at[1] - origin[1];
        host.addView(r, lp);
        r.animate().scaleX(1f + dp(c, 28) / (float) v.getWidth())
                .scaleY(1f + dp(c, 28) / (float) v.getHeight()).alpha(0f).setDuration(450)
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        host.removeView(r);
                    }
                }).start();
    }

    /**
     * The design's {@code mix-blend-mode: lighten} on the hero art. A hardware layer paint is the
     * only way to blend a whole view into what is already on screen before API 29.
     */
    public static void lighten(View v) {
        Paint p = new Paint();
        p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.LIGHTEN));
        v.setLayerType(View.LAYER_TYPE_HARDWARE, p);
    }

    public static void detach(View v) {
        ViewGroup p = (ViewGroup) v.getParent();
        if (p != null) {
            p.removeView(v);
        }
    }

    /** Ring plus outer glow, the design's selected-portrait shadow. */
    public static Drawable selectionRing(Context c, boolean selected) {
        if (!selected) {
            return oval(0, BORDER, dp(c, 1));
        }
        LayerDrawable l = new LayerDrawable(new Drawable[]{
                oval(0, 0x469184d9, dp(c, 5)), oval(0, ACCENT, dp(c, 2))});
        return l;
    }

    /**
     * {@code object-fit: cover} with a vertical focal point, which ImageView's CENTER_CROP fixes
     * at 50%. The design crops its art high (hero 35%, tiles 28%, Mystic Ruins 18%).
     */
    public static class CoverImageView extends ImageView {
        private final float focusY;

        public CoverImageView(Context c, float focusY) {
            super(c);
            this.focusY = focusY;
            setScaleType(ScaleType.MATRIX);
        }

        @Override
        protected boolean setFrame(int l, int t, int r, int b) {
            boolean changed = super.setFrame(l, t, r, b);
            apply();
            return changed;
        }

        @Override
        public void setImageDrawable(Drawable d) {
            super.setImageDrawable(d);
            apply();
        }

        private void apply() {
            Drawable d = getDrawable();
            int vw = getWidth(), vh = getHeight();
            if (d == null || vw == 0 || vh == 0) {
                return;
            }
            float iw = d.getIntrinsicWidth(), ih = d.getIntrinsicHeight();
            if (iw <= 0 || ih <= 0) {
                return;
            }
            float s = Math.max(vw / iw, vh / ih);
            Matrix m = new Matrix();
            m.setScale(s, s);
            m.postTranslate((vw - iw * s) / 2f, (vh - ih * s) * focusY);
            setImageMatrix(m);
        }
    }

    /** A meteor streak, drawn head-bright and fading back along its travel. */
    static void streak(Canvas canvas, Paint paint, float x, float y, float angleDeg,
                       float lengthPx, float thicknessPx, int alpha) {
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(angleDeg + 180f);
        paint.setShader(new LinearGradient(0, 0, lengthPx, 0,
                new int[]{0xfff5f4ff, 0x99d5cefd, 0x00d5cefd}, new float[]{0f, 0.4f, 1f},
                Shader.TileMode.CLAMP));
        paint.setAlpha(alpha);
        canvas.drawRect(0, -thicknessPx / 2f, lengthPx, thicknessPx / 2f, paint);
        canvas.restore();
    }
}
