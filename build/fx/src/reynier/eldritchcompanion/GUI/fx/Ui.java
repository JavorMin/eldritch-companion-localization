package reynier.eldritchcompanion.GUI.fx;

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
        PaintDrawable d = new PaintDrawable();
        d.setShape(new android.graphics.drawable.shapes.RectShape());
        d.setShaderFactory(new ShapeDrawable.ShaderFactory() {
            @Override
            public Shader resize(int w, int h) {
                return new LinearGradient(0, 0, 0, h, colors, stops, Shader.TileMode.CLAMP);
            }
        });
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
        TextView t = text(c, s.toUpperCase(c.getResources().getConfiguration().locale), 10f, color);
        t.setLetterSpacing(0.1f);
        return t;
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
    public static final class CoverImageView extends ImageView {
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
