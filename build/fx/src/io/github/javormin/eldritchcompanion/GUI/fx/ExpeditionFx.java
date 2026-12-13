package io.github.javormin.eldritchcompanion.GUI.fx;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

import io.github.javormin.eldritchcompanion.Decks;

/**
 * The Expedition Deck screen: the active expedition in a gold slot over a sepia world map, then
 * the deck's locations as rows carrying their map token. On a tablet on its side the slot, the
 * help and the actions take a side column, and the deck order runs down two columns beside it.
 *
 * <p>Hooked from GUI.RemoveExpedition.onCreate. The activity's own widgets stay in the tree,
 * hidden: the RadioGroup still carries the selection (a row tap checks its radio) and the three
 * buttons are still the layout's, clicked through {@code performClick()} so the activity's
 * setNextExpedition / removeExpeditions / returnExpeditions handlers do the work as before.
 */
public final class ExpeditionFx {

    private static final int GOLD = 0xffe3c15a;
    private static final int GOLD_TINT = 0x29e3c15a;
    private static final int RULE = 0xff595d6c;
    private static final int ROW_BG = 0xff232532;
    private static final int HELP = 0xff75798c;
    private static final int TAG_BG = 0xff3f424d;

    /** The design's enter easing, {@code cubic-bezier(.2,.8,.2,1)}. */
    private static final PathInterpolator ENTER = new PathInterpolator(.2f, .8f, .2f, 1f);

    /** On its side a tablet puts the active expedition and the actions in a column this wide. */
    private static final int SIDE_DP = 380;

    private final Activity a;
    private final boolean reduced;
    /** Tablet; tablet on its side (side column, deck order in two columns). */
    private final boolean tablet, rail;
    private final String maps;
    private final Set removed;
    private final String active;

    /** The layout's own buttons, in its order: set as next, remove, return. */
    private final List<Button> handlers = new ArrayList<Button>();
    private final List<View> rows = new ArrayList<View>();
    private final List<View> strikes = new ArrayList<View>();
    private final List<TextView> labels = new ArrayList<TextView>();
    private final List<String> locations = new ArrayList<String>();

    private RadioGroup group;
    private LinearLayout list;
    private View slot;
    private ImageView slotThumb;
    private TextView slotName, setNextBtn, removeBtn;
    private int selected = -1;

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "ExpeditionFx.attach");
        Ui.orient(a);
        new ExpeditionFx(a).build();
    }

    private ExpeditionFx(Activity a) {
        this.a = a;
        this.reduced = Ui.reducedMotion(a);
        this.tablet = Ui.tablet(a);
        this.rail = Ui.landscape(a);
        this.maps = Ui.str(a, "rd_exp_maps");
        this.removed = Decks.CARDS.getRemovedExpeditionLocations();
        this.active = Decks.CARDS.getExpeditionLocation();
    }

    private int dp(float v) {
        return Ui.dp(a, v);
    }

    private View find(String name) {
        int id = Ui.resId(a, "id", name);
        return id == 0 ? null : a.findViewById(id);
    }

    // ---- shell --------------------------------------------------------------------------------

    private void build() {
        if (a.getActionBar() != null) {
            a.getActionBar().hide();          // the header carries the title and the compass
        }
        final ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
        ScrollView scroll = (ScrollView) find("removeScroll");
        LinearLayout col = (LinearLayout) scroll.getChildAt(0);
        group = (RadioGroup) find("expeditionGroup");
        View langEn = find("zLangEn");
        ViewGroup langRow = langEn == null ? null : (ViewGroup) langEn.getParent();

        // The old column - label, radio group, three buttons - moves into a zero-height holder.
        // It stays in the tree because the handlers reach the checked radio by findViewById.
        LinearLayout holder = new LinearLayout(a);
        holder.setVisibility(View.INVISIBLE);
        for (int i = col.getChildCount() - 1; i >= 0; i--) {
            View child = col.getChildAt(i);
            if (child instanceof Button) {
                handlers.add(0, (Button) child);
            }
            col.removeViewAt(i);
            holder.addView(child, 0, Ui.lp(0, 0));
        }
        col.addView(body(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        col.addView(holder, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0));
        if (rail) {
            scroll.setPadding(0, 0, 0, dp(12));
        } else if (tablet) {
            scroll.setPadding(dp(24), dp(8), dp(24), dp(12));
        } else {
            scroll.setPadding(dp(16), dp(6), dp(16), dp(12));
        }

        Ui.detach(scroll);
        if (langRow != null) {
            Ui.detach(langRow);
        }
        // The layout's root is dropped rather than reused: it is a LinearLayout in the merged
        // app and a RelativeLayout in the RU and BG ones.
        content.removeAllViews();
        LinearLayout outer = new LinearLayout(a);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.addView(header(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        if (rail) {
            // Side column: the gold slot, the help, and at its foot the actions and the footer.
            LinearLayout side = new LinearLayout(a);
            side.setOrientation(LinearLayout.VERTICAL);
            side.addView(slot(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            side.addView(help(), gap(22));
            side.addView(new View(a), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            LinearLayout bar = footer(langRow);
            bar.setPadding(0, 0, 0, 0);
            side.addView(bar, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout split = new LinearLayout(a);
            split.setOrientation(LinearLayout.HORIZONTAL);
            split.setPadding(dp(28), dp(8), dp(28), dp(24));
            split.addView(side, Ui.lp(dp(SIDE_DP), ViewGroup.LayoutParams.MATCH_PARENT));
            LinearLayout.LayoutParams slp = Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
            slp.leftMargin = dp(32);
            split.addView(scroll, slp);
            outer.addView(split, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        } else {
            outer.addView(scroll, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            LinearLayout.LayoutParams flp = Ui.lp(
                    tablet ? dp(520) : ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            flp.gravity = Gravity.CENTER_HORIZONTAL;
            outer.addView(footer(langRow), flp);
        }

        FrameLayout root = new FrameLayout(a);
        root.setBackgroundColor(Ui.BG);
        root.addView(worldMap(), cover());
        View shade = new View(a);
        shade.setBackground(Ui.vGradient(new int[]{0x33161826, 0xbf161826, 0xff161826},
                new float[]{0f, .45f, .85f}));
        root.addView(shade, cover());
        root.addView(outer, cover());
        content.addView(root, cover());

        // onCreate fills the radio group and styles the footer after this hook, so both are read
        // on the next pass.
        final ViewGroup seg = langRow;
        content.post(new Runnable() {
            @Override
            public void run() {
                fillRows();
                select(-1);
                if (seg != null) {
                    Ui.segmented(seg);
                    Reveal.arm(seg, content);
                }
                Reveal.replay(content);
            }
        });
    }

    private static FrameLayout.LayoutParams cover() {
        return new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    private ImageView worldMap() {
        Ui.CoverImageView map = new Ui.CoverImageView(a, 0.4f);
        map.setImageDrawable(Ui.drawable(a, "rd_world_map"));
        map.setAlpha(0.18f);
        ColorMatrix sepia = new ColorMatrix();
        sepia.setSaturation(0.4f);
        map.setColorFilter(new ColorMatrixColorFilter(sepia));
        Ui.lighten(map);
        return map;
    }

    // ---- header -------------------------------------------------------------------------------

    private LinearLayout header() {
        LinearLayout bar = Ui.row(a);
        bar.setPadding(dp(8), dp(14), dp(12), dp(10));

        FrameLayout back = new FrameLayout(a);
        ImageView arrow = new ImageView(a);
        arrow.setImageDrawable(Ui.drawable(a, "rd_ic_arrow_left"));
        back.addView(arrow, new FrameLayout.LayoutParams(dp(24), dp(24), Gravity.CENTER));
        back.setContentDescription(Ui.str(a, "rd_back"));
        Ui.tap(back, dp(8), 120, new Runnable() {
            @Override
            public void run() {
                a.finish();
            }
        });
        bar.addView(back, Ui.lp(dp(36), dp(36)));

        TextView title = Ui.text(a, Ui.str(a, "title_activity_remove_expedition"),
                tablet ? 28f : 21f, Ui.TEXT);
        title.setTypeface(Ui.caslon(a));
        title.setLetterSpacing(0.02f);
        LinearLayout.LayoutParams tlp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tlp.leftMargin = dp(8);
        bar.addView(title, tlp);

        bar.addView(compass(), Ui.lp(dp(44), dp(44)));
        return bar;
    }

    /** The expedition token, on its gold glow, swinging -6deg to +7deg over 5 s. */
    private FrameLayout compass() {
        FrameLayout f = new FrameLayout(a);
        View glow = new View(a);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setGradientType(GradientDrawable.RADIAL_GRADIENT);
        g.setGradientRadius(dp(22));
        g.setColors(new int[]{0x59e3c15a, 0x00e3c15a});
        f.addView(glow, new FrameLayout.LayoutParams(dp(44), dp(44), Gravity.CENTER));
        glow.setBackground(g);

        ImageView token = new ImageView(a);
        token.setImageDrawable(Ui.drawable(a, "rd_token_expedition"));
        f.addView(token, new FrameLayout.LayoutParams(dp(34), dp(34), Gravity.CENTER));
        if (!reduced) {
            ObjectAnimator swing = ObjectAnimator.ofFloat(token, "rotation", -6f, 7f);
            swing.setDuration(2500);          // one half of the design's 5 s cycle
            swing.setRepeatCount(ValueAnimator.INFINITE);
            swing.setRepeatMode(ValueAnimator.REVERSE);
            swing.setInterpolator(new AccelerateDecelerateInterpolator());
            swing.start();
        }
        return f;
    }

    // ---- body ---------------------------------------------------------------------------------

    /** Slot, deck order and help; on its side only the deck order, the rest goes in the side. */
    private LinearLayout body() {
        LinearLayout body = new LinearLayout(a);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setClipChildren(false);
        if (!rail) {
            body.addView(slot(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        body.addView(sectionRule(), gap(rail ? 6 : 14));

        list = new LinearLayout(a);
        list.setOrientation(rail ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        list.setBaselineAligned(false);
        body.addView(list, gap(14));

        if (!rail) {
            body.addView(help(), gap(14));
        }
        return body;
    }

    private TextView help() {
        TextView help = Ui.text(a, Ui.str(a, "rd_exp_help"), tablet ? 14f : 12f, HELP);
        help.setLineSpacing(0, 1.45f);
        return help;
    }

    /**
     * One row per radio button. Called after onCreate, which is where the group is filled. On its
     * side a tablet runs the deck order down two columns, the numerals keeping the order plain.
     */
    private void fillRows() {
        int n = group.getChildCount(), half = (n + 1) / 2;
        LinearLayout first = list, second = list;
        if (rail) {
            first = new LinearLayout(a);
            first.setOrientation(LinearLayout.VERTICAL);
            second = new LinearLayout(a);
            second.setOrientation(LinearLayout.VERTICAL);
            list.addView(first, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            LinearLayout.LayoutParams lp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            lp.leftMargin = dp(12);
            list.addView(second, lp);
        }
        for (int i = 0; i < n; i++) {
            RadioButton radio = (RadioButton) group.getChildAt(i);
            View row = row(i, radio.getText().toString());
            rows.add(row);
            boolean top = i == 0 || (rail && i == half);
            LinearLayout.LayoutParams lp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(tablet ? 56 : 52));
            lp.topMargin = top ? 0 : dp(tablet ? 8 : 4);
            (rail && i >= half ? second : first).addView(row, lp);
        }
    }

    private LinearLayout.LayoutParams gap(int topDp) {
        LinearLayout.LayoutParams lp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(topDp);
        return lp;
    }

    private View slot() {
        LinearLayout s = Ui.row(a);
        s.setPadding(dp(12), dp(12), dp(12), dp(12));
        GradientDrawable bg = new GradientDrawable(rail
                ? GradientDrawable.Orientation.TOP_BOTTOM : GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{GOLD_TINT, 0x99161826, 0x99161826});
        bg.setCornerRadius(dp(rail ? 12 : 8));
        bg.setStroke(dp(1), GOLD);
        s.setBackground(bg);

        slotThumb = new ImageView(a);
        View thumb = thumb(slotThumb, active, false);
        TextView kicker = Ui.kicker(a, Ui.str(a, "rd_exp_active"), GOLD);
        slotName = Ui.text(a, active, rail ? 38f : tablet ? 26f : 22f, Ui.TEXT);
        slotName.setTypeface(Ui.caslon(a));
        slot = s;

        if (rail) {
            // The side column's centrepiece: the token large, the name under it.
            s.setOrientation(LinearLayout.VERTICAL);
            s.setGravity(Gravity.CENTER_HORIZONTAL);
            s.setPadding(dp(24), dp(28), dp(24), dp(26));
            s.addView(thumb, Ui.lp(dp(112), dp(112)));
            kicker.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams klp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            klp.topMargin = dp(18);
            s.addView(kicker, klp);
            slotName.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams nlp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            nlp.topMargin = dp(4);
            s.addView(slotName, nlp);
            return s;
        }

        int size = dp(tablet ? 52 : 44);
        s.addView(thumb, Ui.lp(size, size));

        LinearLayout names = new LinearLayout(a);
        names.setOrientation(LinearLayout.VERTICAL);
        names.addView(kicker,
                Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        names.addView(slotName, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams nlp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        nlp.leftMargin = dp(12);
        s.addView(names, nlp);
        return s;
    }

    /** Fading rules either side of the DECK ORDER label. */
    private LinearLayout sectionRule() {
        LinearLayout r = Ui.row(a);
        r.addView(line(true), Ui.lp(0, dp(1), 1f));
        TextView label = Ui.kicker(a, Ui.str(a, "rd_exp_order"), Ui.ACCENT_LIGHT);
        label.setLetterSpacing(0.14f);
        LinearLayout.LayoutParams llp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        llp.leftMargin = dp(12);
        llp.rightMargin = dp(12);
        r.addView(label, llp);
        r.addView(line(false), Ui.lp(0, dp(1), 1f));
        return r;
    }

    private View line(boolean fadeIn) {
        View v = new View(a);
        v.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                fadeIn ? new int[]{0x00595d6c, RULE} : new int[]{RULE, 0x00595d6c}));
        return v;
    }

    /** A location row: numeral, map token, name with its strike, and its Current / Removed tag. */
    private View row(final int index, String name) {
        locations.add(name);
        boolean gone = removed.contains(name);

        LinearLayout row = Ui.row(a);
        row.setPadding(dp(12), 0, dp(10), 0);
        row.setBackground(rowBackground(false));
        row.setAlpha(gone ? 0.5f : 1f);

        TextView numeral = Ui.text(a, String.valueOf(index + 1), tablet ? 17f : 15f, Ui.MUTED);
        numeral.setTypeface(Ui.caslon(a));
        numeral.setGravity(Gravity.CENTER);
        row.addView(numeral, Ui.lp(dp(tablet ? 22 : 16), ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams tlp = tablet ? Ui.lp(dp(36), dp(36)) : Ui.lp(dp(32), dp(32));
        tlp.leftMargin = dp(12);
        row.addView(thumb(new ImageView(a), name, gone), tlp);

        // A location already out of the deck is struck through by the paint itself; the line the
        // Remove action draws over 300 ms is the view beside it, sized to the name at that point.
        FrameLayout nameBox = new FrameLayout(a);
        TextView label = Ui.text(a, name, tablet ? 20f : 17f, Ui.TEXT);
        label.setTypeface(Ui.caslon(a));
        label.setSingleLine(true);              // the row is 52 dp; a long name ellipsizes
        label.setEllipsize(android.text.TextUtils.TruncateAt.END);
        if (gone) {
            label.setPaintFlags(label.getPaintFlags() | Paint.STRIKE_THRU_TEXT_FLAG);
        }
        nameBox.addView(label, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.CENTER_VERTICAL));
        View strike = new View(a);
        strike.setBackgroundColor(Ui.TEXT2);
        strike.setVisibility(View.INVISIBLE);
        strike.setPivotX(0f);
        nameBox.addView(strike, new FrameLayout.LayoutParams(0, Math.max(1, dp(1.5f)),
                Gravity.CENTER_VERTICAL));
        strikes.add(strike);
        labels.add(label);
        LinearLayout.LayoutParams nlp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        nlp.leftMargin = dp(12);
        row.addView(nameBox, nlp);

        if (name.equals(active)) {
            row.addView(tag("rd_exp_current", Ui.SEG_ACTIVE, Ui.SEG_TEXT));
        } else if (gone) {
            row.addView(tag("rd_exp_removed", TAG_BG, Ui.TEXT));
        }

        Ui.tap(row, dp(8), 0, new Runnable() {
            @Override
            public void run() {
                select(selected == index ? -1 : index);
            }
        });
        return row;
    }

    private TextView tag(String string, int background, int color) {
        TextView t = Ui.text(a, Ui.str(a, string), 10f, color);
        t.setLetterSpacing(0.02f);
        t.setBackground(Ui.rect(background, 0, 0, dp(6)));
        t.setPadding(dp(10), dp(3), dp(10), dp(3));
        return t;
    }

    /** A round map token with the design's 1 dp ring, greyed out when its location is removed. */
    private View thumb(ImageView image, String location, boolean gone) {
        FrameLayout holder = new FrameLayout(a);
        image.setScaleType(ImageView.ScaleType.CENTER_CROP);
        if (gone) {
            ColorMatrix grey = new ColorMatrix();
            grey.setSaturation(0f);
            image.setColorFilter(new ColorMatrixColorFilter(grey));
        }
        Ui.circle(image);
        holder.addView(image, cover());
        View ring = new View(a);
        ring.setBackground(Ui.oval(0, RULE, dp(1)));
        holder.addView(ring, cover());
        setThumb(image, location);
        return holder;
    }

    /** The token art for a location, or nothing at all when it has none (an empty deck). */
    private void setThumb(ImageView image, String location) {
        String key = Fx.expMap(location, maps);
        Drawable token = key == null ? null : Ui.drawable(a, "rd_map_" + key);
        image.setImageDrawable(token);
        ((View) image.getParent()).setVisibility(token == null ? View.GONE : View.VISIBLE);
    }

    private GradientDrawable rowBackground(boolean selected) {
        return Ui.rect(selected ? Ui.ACCENT_TINT : ROW_BG, selected ? Ui.ACCENT : 0,
                selected ? dp(1) : 0, dp(8));
    }

    // ---- selection ----------------------------------------------------------------------------

    /** Checks the activity's radio, which is what the three handlers read. */
    private void select(int index) {
        selected = index;
        for (int i = 0; i < rows.size(); i++) {
            rows.get(i).setBackground(rowBackground(i == index));
        }
        if (index < 0) {
            group.clearCheck();
        } else {
            group.check(group.getChildAt(index).getId());
        }
        boolean any = index >= 0;
        enable(setNextBtn, any);
        enable(removeBtn, any);
        removeBtn.setText(handlers.get(isRemoved(index) ? 2 : 1).getText());
    }

    private boolean isRemoved(int index) {
        return index >= 0 && removed.contains(locations.get(index));
    }

    private void enable(TextView button, boolean on) {
        button.setEnabled(on);
        button.setAlpha(on ? 1f : 0.45f);
    }

    // ---- actions ------------------------------------------------------------------------------

    /** The selected row rises into the slot, the slot pulses, then the activity's own handler. */
    private void setNext() {
        if (selected < 0) {
            return;
        }
        final Button handler = handlers.get(0);
        if (reduced) {
            handler.performClick();
            return;
        }
        final View row = rows.get(selected);
        final String name = locations.get(selected);
        int[] at = new int[2], to = new int[2];
        row.getLocationInWindow(at);
        slot.getLocationInWindow(to);
        // On its side the slot is outside the list's scroll, which would clip a rising row: the
        // row only fades there, and the slot's pulse carries the move.
        row.animate().translationY(rail ? 0 : to[1] - at[1]).scaleX(.98f).scaleY(.98f).alpha(.2f)
                .setDuration(380).setInterpolator(ENTER).withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        slotName.setText(name);
                        setThumb(slotThumb, name);
                        Ui.ring(slot, Ui.dp(a, 8));
                        slot.postDelayed(new Runnable() {
                            @Override
                            public void run() {
                                handler.performClick();
                            }
                        }, 520);
                    }
                }).start();
    }

    /** Remove draws the strike-through first; Return has nothing to draw. */
    private void toggleRemove() {
        if (selected < 0) {
            return;
        }
        final Button handler = handlers.get(isRemoved(selected) ? 2 : 1);
        if (isRemoved(selected) || reduced) {
            handler.performClick();
            return;
        }
        View strike = strikes.get(selected);
        strike.getLayoutParams().width = labels.get(selected).getWidth();
        strike.setLayoutParams(strike.getLayoutParams());
        strike.setVisibility(View.VISIBLE);
        strike.setScaleX(0f);
        strike.animate().scaleX(1f).setDuration(300).withEndAction(new Runnable() {
            @Override
            public void run() {
                handler.performClick();
            }
        }).start();
    }

    // ---- footer -------------------------------------------------------------------------------

    private LinearLayout footer(ViewGroup langRow) {
        LinearLayout bar = new LinearLayout(a);
        bar.setOrientation(LinearLayout.VERTICAL);
        bar.setPadding(dp(16), dp(8), dp(16), dp(14));

        setNextBtn = action(handlers.get(0).getText(), true, new Runnable() {
            @Override
            public void run() {
                setNext();
            }
        });
        removeBtn = action(handlers.get(1).getText(), false, new Runnable() {
            @Override
            public void run() {
                toggleRemove();
            }
        });
        int height = dp(tablet ? 50 : 44);
        LinearLayout actions = Ui.row(a);
        actions.addView(setNextBtn, Ui.lp(0, height, 2f));
        LinearLayout.LayoutParams rlp = Ui.lp(0, height, 1f);
        rlp.leftMargin = dp(tablet ? 10 : 8);
        actions.addView(removeBtn, rlp);
        bar.addView(actions, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        if (langRow != null) {
            LinearLayout.LayoutParams flp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(tablet ? 40 : 34));
            flp.topMargin = dp(tablet ? 12 : 8);
            bar.addView(langRow, flp);
        }
        return bar;
    }

    private TextView action(CharSequence label, boolean primary, final Runnable run) {
        TextView b = Ui.text(a, label.toString(), tablet ? 15f : 14f,
                primary ? Ui.ACCENT : Ui.TEXT);
        b.setGravity(Gravity.CENTER);
        b.setBackground(Ui.rect(0, primary ? Ui.ACCENT : Ui.BORDER, dp(1), dp(8)));
        Ui.tap(b, dp(8), 120, new Runnable() {
            @Override
            public void run() {
                run.run();
            }
        });
        return b;
    }
}
