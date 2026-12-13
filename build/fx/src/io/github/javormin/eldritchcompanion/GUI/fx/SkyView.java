package io.github.javormin.eldritchcompanion.GUI.fx;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;

/**
 * The night sky behind Setup and End game: the design's radial gradient, four seeded star layers
 * on two twinkle loops, and a shooting star every 2.5-7.5 s.
 *
 * <p>The layers are generated from {@link Fx.Rnd} so the constellation is the design's own and is
 * the same on every launch. Reduced motion keeps the stars and drops the meteors.
 */
public final class SkyView extends View {

    /** count, diameter in dp, colour - the four layers of the prototype's starsEl(). */
    private static final int[] COUNT = {240, 85, 30, 10};
    private static final float[] SIZE = {1.2f, 2f, 2.5f, 3f};
    private static final int[] COLOR = {0xffe9e9ed, 0xffd2cefd, 0xfff5f4ff, 0xfff5f4ff};
    private static final float LAYER_ALPHA = 0.55f;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint meteorPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final boolean reduced;
    private final float density;

    private float[][] stars;          // per layer: x0,y0,x1,y1,...
    private Shader sky;

    /** The design's meteor band on Setup: x in [20,320] dp, y in [10,270] dp; Main: y <= 80 dp. */
    private static final float METEOR_MAX_Y = 270f;
    private static final float METEOR_MAX_Y_BAND = 80f;

    /** Main's header band: the design puts a streak over the Ancient One art, and no stars. */
    private boolean band;

    private long meteorAt;
    private float mx, my, mAngle, mTravel, mDur;

    private final Fx.Rnd meteorRnd = new Fx.Rnd(SystemClock.uptimeMillis() & 0x7fffffff | 1);

    /** 0 when the field is simply there; otherwise the uptime the layer fade-in started at. */
    private long fadeAt;

    /** The design's post-End-game entrance: each layer fades in over 0.9 s, 0.25 s apart. */
    private static final int FADE_MS = 900;
    private static final int FADE_STAGGER_MS = 250;

    /**
     * Fade the star layers in one after the other; the sky gradient stays put. Reduced motion
     * gets the design's plain 150 ms fade of the whole field instead of the staggered one.
     */
    public void fadeIn() {
        if (reduced) {
            setAlpha(0f);
            animate().alpha(1f).setDuration(150).start();
            return;
        }
        fadeAt = SystemClock.uptimeMillis();
        invalidate();
    }

    /** How far layer {@code layer} has faded in, 0..1; 1 whenever no fade is running. */
    private float layerIn(int layer, long t) {
        if (fadeAt == 0) {
            return 1f;
        }
        float p = (t - fadeAt - (long) layer * FADE_STAGGER_MS) / (float) FADE_MS;
        return p <= 0f ? 0f : (p >= 1f ? 1f : 1f - (1f - p) * (1f - p));   // ease-out
    }

    /** Uptime by which every layer has arrived. */
    private long fadeEnd() {
        return fadeAt + (COUNT.length - 1L) * FADE_STAGGER_MS + FADE_MS;
    }

    /** The Main header band: shooting stars only, over whatever is already drawn there. */
    public static SkyView band(Context c) {
        SkyView v = new SkyView(c);
        v.band = true;
        return v;
    }

    public SkyView(Context c) {
        super(c);
        reduced = Ui.reducedMotion(c);
        density = c.getResources().getDisplayMetrics().density;
        setWillNotDraw(false);
        meteorAt = SystemClock.uptimeMillis() + nextGap();
    }

    private long nextGap() {
        return (long) meteorRnd.range(2500, 7500);
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        if (band) {
            return;
        }
        Fx.Rnd r = new Fx.Rnd(1337);
        stars = new float[COUNT.length][];
        for (int l = 0; l < COUNT.length; l++) {
            float[] pts = new float[COUNT[l] * 2];
            for (int i = 0; i < COUNT[l]; i++) {
                pts[i * 2] = (float) (r.next() * w);
                pts[i * 2 + 1] = (float) (r.next() * h);
            }
            stars[l] = pts;
        }
        // radial-gradient(140% 70% at 50% -10%, ...) - a circular shader squashed to the ellipse.
        float rx = 1.4f * w, ry = 0.7f * h;
        sky = new RadialGradient(w / 2f, -0.1f * h, rx,
                new int[]{0xff2a3060, 0xff1a1f3d, 0xff161826, 0xff0f1019},
                new float[]{0f, 0.4f, 0.75f, 1f}, Shader.TileMode.CLAMP);
        Matrix m = new Matrix();
        m.setScale(1f, ry / rx, w / 2f, -0.1f * h);
        sky.setLocalMatrix(m);
    }

    /** opacity .45 <-> 1 over a period, the prototype's two twinkle loops. */
    private static float twinkle(long t, long periodMs, boolean reverse) {
        double phase = (t % periodMs) / (double) periodMs;
        if (reverse) {
            phase = 1 - phase;
        }
        return (float) (0.45 + 0.55 * (0.5 - 0.5 * Math.cos(phase * 2 * Math.PI)));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth(), h = getHeight();
        if (band) {
            if (!reduced && drawMeteor(canvas, SystemClock.uptimeMillis())) {
                postInvalidateDelayed(16);
            } else if (!reduced) {
                postInvalidateDelayed(60);
            }
            return;
        }
        if (stars == null || w == 0) {
            return;
        }
        paint.setShader(sky);
        paint.setAlpha(255);
        canvas.drawRect(0, 0, w, h, paint);
        paint.setShader(null);

        long t = SystemClock.uptimeMillis();
        float[] layerAlpha = reduced
                ? new float[]{0.85f, 0.85f, 0.85f, 0.95f}
                : new float[]{twinkle(t, 4500, false), twinkle(t, 6500, true),
                        twinkle(t, 4500, false), 0.95f};

        boolean fading = fadeAt != 0;
        for (int l = 0; l < stars.length; l++) {
            paint.setColor(COLOR[l]);
            float radius = SIZE[l] * density / 2f;
            float in = layerIn(l, t);
            float[] pts = stars[l];
            for (int i = 0; i < pts.length; i += 2) {
                // The design masks the field to 45% by the bottom edge.
                float fade = 1f - 0.55f * Math.max(0f, (pts[i + 1] / h - 0.3f) / 0.7f);
                paint.setAlpha(Math.round(255 * LAYER_ALPHA * layerAlpha[l] * fade * in));
                canvas.drawCircle(pts[i], pts[i + 1], radius, paint);
            }
        }

        if (fading && t >= fadeEnd()) {
            fadeAt = 0;
        }
        if (reduced) {
            // Static frame: no twinkle, no meteors, and nothing to schedule.
            return;
        }
        boolean meteorLive = drawMeteor(canvas, t);
        postInvalidateDelayed(meteorLive || fading ? 16 : 60);
    }

    /** @return true while a streak is on screen. */
    private boolean drawMeteor(Canvas canvas, long t) {
        if (mDur == 0f) {
            if (t < meteorAt) {
                return false;
            }
            mx = (float) meteorRnd.range(20, 320) * density;
            my = (float) meteorRnd.range(10, band ? METEOR_MAX_Y_BAND : METEOR_MAX_Y) * density;
            mAngle = (float) meteorRnd.range(20, 45);
            mTravel = (float) meteorRnd.range(180, 320) * density;
            mDur = (float) meteorRnd.range(900, 1400);
            meteorAt = t;
        }
        float p = (t - meteorAt) / mDur;
        if (p >= 1f) {
            mDur = 0f;
            meteorAt = t + nextGap();
            return false;
        }
        float eased = 1f - (1f - p) * (1f - p);                       // ease-out
        double a = Math.toRadians(mAngle);
        float x = mx + (float) Math.cos(a) * mTravel * eased;
        float y = my + (float) Math.sin(a) * mTravel * eased;
        int alpha = Math.round(255 * Math.min(1f, p / 0.08f) * (1f - eased));
        Ui.streak(canvas, meteorPaint, x, y, mAngle, 110 * density, 1.5f * density, alpha);
        return true;
    }
}
