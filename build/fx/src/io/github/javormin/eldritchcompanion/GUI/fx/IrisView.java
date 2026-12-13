package io.github.javormin.eldritchcompanion.GUI.fx;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;

/**
 * The scene change between Setup and Main: a black disc that grows from the centre to cover the
 * screen (close) or shrinks away to reveal it (open). The design's {@code clip-path: circle()}.
 */
public final class IrisView extends View {

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private float radius = -1f;       // < 0 until the animator's first frame
    private float startFrom;

    private IrisView(Context c) {
        super(c);
        paint.setColor(0xff05060b);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float r = radius < 0 ? startFrom * full() : radius;
        canvas.drawCircle(getWidth() / 2f, getHeight() / 2f, r, paint);
    }

    private float full() {
        return (float) Math.hypot(getWidth(), getHeight()) / 2f * 1.06f;
    }

    private static IrisView add(ViewGroup root) {
        IrisView v = new IrisView(root.getContext());
        root.addView(v, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return v;
    }

    /** Closes to black over the whole screen, then runs {@code then}. */
    public static void close(ViewGroup root, final Runnable then) {
        if (Ui.reducedMotion(root.getContext())) {
            then.run();
            return;
        }
        final IrisView v = add(root);
        v.run(0f, 1f, 500, new PathInterpolator(.4f, 0f, .6f, 1f), then);
    }

    /** Opens on a screen that is already there; removes itself when done. */
    public static void open(final ViewGroup root) {
        if (Ui.reducedMotion(root.getContext())) {
            return;
        }
        final IrisView v = add(root);
        v.run(1f, 0f, 550, new PathInterpolator(.2f, .8f, .2f, 1f), new Runnable() {
            @Override
            public void run() {
                root.removeView(v);
            }
        });
    }

    private void run(final float from, final float to, int ms, PathInterpolator easing,
                     final Runnable then) {
        startFrom = from;
        // The view has no size until it is laid out; start on the next frame.
        post(new Runnable() {
            @Override
            public void run() {
                ValueAnimator a = ValueAnimator.ofFloat(from, to);
                a.setDuration(ms);
                a.setInterpolator(easing);
                a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override
                    public void onAnimationUpdate(ValueAnimator v) {
                        radius = ((Float) v.getAnimatedValue()) * full();
                        invalidate();
                    }
                });
                a.addListener(new AnimatorListenerAdapter() {
                    @Override
                    public void onAnimationEnd(Animator anim) {
                        then.run();
                    }
                });
                a.start();
            }
        });
    }
}
