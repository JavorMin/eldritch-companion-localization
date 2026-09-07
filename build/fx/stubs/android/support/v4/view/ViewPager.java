package android.support.v4.view;

import android.content.Context;
import android.view.ViewGroup;

/**
 * Compile-only declaration of the support-library pager the gallery already uses. Never dexed:
 * the class that runs is the one bundled in the APK. Only the three members the card screen
 * touches are declared - the current page, and the listener it wraps to mirror the page change.
 */
public class ViewPager extends ViewGroup {

    public ViewPager(Context context) {
        super(context);
    }

    public int getCurrentItem() {
        throw new UnsupportedOperationException("stub");
    }

    public void setOnPageChangeListener(OnPageChangeListener listener) {
        throw new UnsupportedOperationException("stub");
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        throw new UnsupportedOperationException("stub");
    }

    public interface OnPageChangeListener {
        void onPageScrolled(int position, float positionOffset, int positionOffsetPixels);

        void onPageSelected(int position);

        void onPageScrollStateChanged(int state);
    }
}
