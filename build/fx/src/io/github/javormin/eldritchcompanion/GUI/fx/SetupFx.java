package io.github.javormin.eldritchcompanion.GUI.fx;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.animation.OvershootInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Switch;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.github.javormin.eldritchcompanion.GUI.Setup;

/**
 * Setup: night sky, Ancient One hero and portrait picker, expansion rows, Start / Continue.
 * A tablet shows the portraits as a grid and the expansions in two columns; on its side the hero
 * becomes a side panel carrying Start, Continue and the language footer.
 *
 * <p>Hooked from GUI.Setup.onCreate after setContentView. The activity's own widgets stay in the
 * tree and keep driving the game: the portrait row mirrors the (hidden) Ancient One Spinner and
 * selects by index, each expansion row wraps that expansion's CheckBox, and Start and Continue are
 * the layout's own buttons restyled - so every view id and onClick handler survives.
 */
public final class SetupFx {

    /** Expansion rows in the design's order: checkbox id, glyph drawable, parent checkbox id. */
    private static final String[][] EXPANSIONS = {
            {"baseBox", "rd_elder_sign", null},
            {"forsakenLoreBox", "rd_exp_fl", null},
            {"mountainsOfMadnessBox", "rd_exp_mom", null},
            {"antarcticaBox", null, "mountainsOfMadnessBox"},
            {"strangeRemnantsBox", "rd_exp_sr", null},
            {"cosmicAlignmentBox", null, "strangeRemnantsBox"},
            {"underThePyramidsBox", "rd_exp_utp", null},
            {"egyptBox", null, "underThePyramidsBox"},
            {"litanyOfSecretsBox", null, "underThePyramidsBox"},
            {"signsOfCarcosaBox", "rd_exp_soc", null},
            {"theDreamlandsBox", "rd_exp_td", null},
            {"dreamlandsBoardBox", null, "theDreamlandsBox"},
            {"citiesInRuinBox", "rd_exp_cir", null},
            {"masksOfNyarlathotepBox", "rd_exp_mon", null},
    };

    /** Ancient One key -> the checkbox of the expansion it comes with (the picker's subline). */
    private static final String[][] AO_EXPANSION = {
            {"Azathoth", "baseBox"},
            {"Yog-Sothoth", "baseBox"},
            {"Shub-Niggurath", "baseBox"},
            {"Cthulhu", "baseBox"},
            {"Yig", "forsakenLoreBox"},
            {"Rise of the Elder Things", "mountainsOfMadnessBox"},
            {"Ithaqua", "mountainsOfMadnessBox"},
            {"Syzygy", "strangeRemnantsBox"},
            {"Abhoth", "underThePyramidsBox"},
            {"Nephren-Ka", "underThePyramidsBox"},
            {"Hastur", "signsOfCarcosaBox"},
            {"Hypnos", "theDreamlandsBox"},
            {"Atlach-Nacha", "theDreamlandsBox"},
            {"Shudde M'ell", "citiesInRuinBox"},
            {"Nyarlathotep", "masksOfNyarlathotepBox"},
            {"Antediluvium", "masksOfNyarlathotepBox"},
    };

    private static final int HERO_DP = 150;
    private static final int CELL_DP = 92;
    private static final int PORTRAIT_DP = 64;
    // Tablets: a taller hero in portrait, the hero as a side panel on its side, a portrait grid.
    private static final int TABLET_HERO_DP = 220;
    private static final int RAIL_DP = 420;
    private static final int TABLET_PORTRAIT_DP = 76;
    /** On a tablet the expansions run in two columns; this one heads the second. */
    private static final String SECOND_COLUMN = "underThePyramidsBox";

    /** The instance the resume hook talks to; a weak reference, as Main's. */
    private static java.lang.ref.WeakReference<SetupFx> current;

    private final Activity a;
    private final boolean reduced;
    /** Tablet; tablet on its side (hero as a side panel carrying Start and the footer). */
    private final boolean tablet, rail;
    private final Map<String, CheckBox> boxes = new HashMap<String, CheckBox>();
    private final Map<String, CharSequence> labels = new HashMap<String, CharSequence>();
    private final Map<String, View> rows = new HashMap<String, View>();

    private Spinner spinner;
    private Switch all;
    /** A programmatic sync is in flight: the switch and the boxes must not answer each other. */
    private boolean syncing;
    private SkyView sky;
    /** The portraits: one scrolling row on a phone, a grid on a tablet. */
    private ViewGroup aoRow;
    private LinearLayout heroCap;
    private TextView subline;
    private Ui.CoverImageView heroFront, heroBack;
    private String heroKey;
    private SpinnerAdapter lastAdapter;
    private int lastSelection = -1;

    public static void attach(Activity a) {
        Ui.orient(a);
        SetupFx fx = new SetupFx(a);
        current = new java.lang.ref.WeakReference<SetupFx>(fx);
        fx.build();
    }

    /**
     * End of onResume. Setup is never recreated by End game - it has been sitting under Main all
     * along - so the scene change the design asks for is staged here, on the way back up.
     */
    public static void resume(Activity a) {
        if (!Ui.endPending || recreatePending(a)) {
            return;
        }
        Ui.endPending = false;
        SetupFx fx = current == null ? null : current.get();
        if (fx == null || fx.a != a) {
            return;
        }
        IrisView.open((ViewGroup) a.findViewById(android.R.id.content));
        fx.sky.fadeIn();
    }

    /**
     * LangHelper.syncLocale runs at the top of Setup.onResume and recreates the activity when the
     * window was styled in another language - after a switch on Main, that is this instance. The
     * same test here leaves the flag set for the instance that replaces it, which would otherwise
     * come up with no iris and no star fade.
     */
    private static boolean recreatePending(Activity a) {
        Object tag = a.getWindow().getDecorView().getTag();     // styleFooter stamps the language
        return tag != null
                && !tag.equals(a.getSharedPreferences("app", 0).getString("lang", "en"));
    }

    private SetupFx(Activity a) {
        this.a = a;
        this.reduced = Ui.reducedMotion(a);
        this.tablet = Ui.tablet(a);
        this.rail = Ui.landscape(a);
    }

    private int dp(float v) {
        return Ui.dp(a, v);
    }

    private View find(String name) {
        int id = Ui.resId(a, "id", name);
        return id == 0 ? null : a.findViewById(id);
    }

    private void build() {
        // A Start that raised "choose an expansion" and never left leaves nothing behind.
        Ui.irisPending = false;
        if (a.getActionBar() != null) {
            a.getActionBar().hide();     // Setup has no options menu; the design has no bar
        }

        final ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
        ScrollView scroll = (ScrollView) find("setupScrollView");
        LinearLayout col = (LinearLayout) find("linearLayout");
        spinner = (Spinner) find("spinner");
        Button start = (Button) find("startButton");
        Button cont = (Button) find("continueButton");
        View expanHeader = find("expanHeader");
        View ancientHeader = find("ancientHeader");
        View langEn = find("zLangEn");
        final ViewGroup footer = langEn == null ? null : (ViewGroup) langEn.getParent();

        for (String[] e : EXPANSIONS) {
            CheckBox cb = (CheckBox) find(e[0]);
            boxes.put(e[0], cb);
            labels.put(e[0], cb.getText());
        }

        col.removeAllViews();
        col.setPadding(0, dp(4), 0, dp(12));
        if (rail) {
            scroll.setPadding(dp(20), dp(30), dp(28), dp(16));
        } else if (tablet) {
            scroll.setPadding(dp(16), dp(8), dp(16), 0);
        } else {
            scroll.setPadding(0, 0, 0, 0);
        }

        col.addView(pad(Ui.kicker(a, Ui.str(a, "rd_hdr_ancient_one"),
                Ui.ACCENT_LIGHT)), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        col.addView(picker(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        // On its side the pick is summed up under the title in the side panel instead.
        subline = Ui.text(a, "", rail ? 15f : 11f, rail ? Ui.TEXT2 : Ui.MUTED);
        if (!rail) {
            col.addView(pad(subline), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        LinearLayout.LayoutParams klp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        klp.topMargin = dp(tablet ? 26 : 18);
        klp.bottomMargin = dp(4);
        col.addView(expansionsHeader(), klp);
        expansionRows(col);
        syncAll();

        // Kept in the tree, out of the design: the app still reads and styles them.
        hide(col, expanHeader);
        hide(col, ancientHeader);
        Ui.detach(spinner);
        spinner.setVisibility(View.INVISIBLE);
        col.addView(spinner, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0));

        // The tree's own root differs between the apps - a LinearLayout wrapping the scroll and
        // the language footer in the merged app, the bare ScrollView in RU and BG - so the
        // screen's column is built here rather than inferred from it.
        Ui.detach(scroll);
        if (footer != null) {
            Ui.detach(footer);
        }
        content.removeAllViews();
        sky = new SkyView(a);
        content.addView(sky, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout outer = new LinearLayout(a);
        outer.setOrientation(rail ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        content.addView(outer, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        if (rail) {
            // The hero on its side: title, the pick, Start and the footer down the left; the
            // choices fill the right.
            outer.addView(hero(), Ui.lp(dp(RAIL_DP), ViewGroup.LayoutParams.MATCH_PARENT));
            outer.addView(scroll, Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
            LinearLayout.LayoutParams slp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(10);
            heroCap.addView(subline, slp);
            LinearLayout bar = actions(start, cont);
            bar.setPadding(0, 0, 0, 0);
            LinearLayout.LayoutParams alp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            alp.topMargin = dp(30);
            heroCap.addView(bar, alp);
            if (footer != null) {
                LinearLayout.LayoutParams flp =
                        Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(40));
                flp.topMargin = dp(12);
                heroCap.addView(footer, flp);
            }
        } else {
            outer.addView(hero(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(tablet ? TABLET_HERO_DP : HERO_DP)));
            outer.addView(scroll, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            LinearLayout.LayoutParams alp = Ui.lp(
                    tablet ? dp(480) : ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            alp.gravity = Gravity.CENTER_HORIZONTAL;
            outer.addView(actions(start, cont), alp);
            if (footer != null) {
                LinearLayout.LayoutParams flp = Ui.lp(
                        tablet ? dp(360) : ViewGroup.LayoutParams.MATCH_PARENT,
                        dp(tablet ? 40 : 34));
                flp.gravity = Gravity.CENTER_HORIZONTAL;
                flp.leftMargin = dp(16);
                flp.rightMargin = dp(16);
                flp.bottomMargin = dp(14);
                outer.addView(footer, flp);
            }
        }

        syncPicker();
        aoRow.getViewTreeObserver().addOnPreDrawListener(
                new ViewTreeObserver.OnPreDrawListener() {
                    @Override
                    public boolean onPreDraw() {
                        // A rebuild adds unmeasured cells; skip this frame so they lay out first.
                        return !syncPicker();
                    }
                });

        // onCreate sets the display face on the buttons and styles the footer after this hook.
        final Button fStart = start, fCont = cont;
        content.post(new Runnable() {
            @Override
            public void run() {
                fStart.setTypeface(Typeface.DEFAULT);
                fCont.setTypeface(Typeface.DEFAULT);
                if (footer != null) {
                    Ui.segmented(footer);
                    Reveal.arm(footer, content);
                }
                Reveal.replay(content);
            }
        });
    }

    // ---- hero ---------------------------------------------------------------------------------

    private FrameLayout hero() {
        FrameLayout hero = new FrameLayout(a);
        heroBack = heroArt();
        heroFront = heroArt();
        heroBack.setAlpha(0f);
        hero.addView(heroBack, cover());
        hero.addView(heroFront, cover());

        View grad = new View(a);
        grad.setBackground(rail
                ? Ui.vGradient(new int[]{0x1f161826, 0x8c161826, 0xf7161826},
                        new float[]{0f, 0.48f, 0.78f})
                : Ui.vGradient(new int[]{0x26161826, 0x8c161826, 0xd9161826},
                        new float[]{0f, 0.7f, 1f}));
        hero.addView(grad, cover());
        if (rail) {
            View fade = new View(a);
            fade.setBackground(Ui.hFade());
            hero.addView(fade, cover());
        }

        LinearLayout cap = new LinearLayout(a);
        cap.setOrientation(LinearLayout.VERTICAL);

        LinearLayout kick = Ui.row(a);
        ImageView icon = new ImageView(a);
        icon.setImageDrawable(a.getResources().getDrawable(a.getApplicationInfo().icon));
        kick.addView(icon, Ui.lp(dp(18), dp(18)));
        TextView name = Ui.kicker(a, Ui.str(a, "app_name"),
                Ui.ACCENT_LIGHT);
        name.setSingleLine(true);
        LinearLayout.LayoutParams nlp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.leftMargin = dp(6);
        kick.addView(name, nlp);
        cap.addView(kick, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = Ui.text(a, Ui.str(a, "rd_new_game"),
                rail ? 46f : tablet ? 38f : 30f, Ui.TEXT);
        title.setTypeface(Ui.caslon(a));
        LinearLayout.LayoutParams tlp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = dp(2);
        cap.addView(title, tlp);

        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(
                rail ? ViewGroup.LayoutParams.MATCH_PARENT : ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.START);
        clp.leftMargin = dp(rail ? 32 : tablet ? 24 : 16);
        clp.rightMargin = rail ? dp(32) : 0;
        clp.bottomMargin = dp(rail ? 28 : tablet ? 14 : 8);
        hero.addView(cap, clp);
        heroCap = cap;
        return hero;
    }

    private Ui.CoverImageView heroArt() {
        Ui.CoverImageView v = new Ui.CoverImageView(a, 0.35f);
        v.setAlpha(0.65f);
        Ui.lighten(v);
        return v;
    }

    private static FrameLayout.LayoutParams cover() {
        return new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    /** Cross-fade to the pick's art; the design's 600 ms. Random keeps Azathoth, as the prototype. */
    private void setHero(String key) {
        if (key.equals(heroKey)) {
            return;
        }
        android.graphics.drawable.Drawable art = Ui.drawable(a, "rd_ao_" + Fx.slug(key));
        if (art == null) {
            // Keep heroKey on the art that is actually showing, so a later retry still fires.
            return;
        }
        boolean first = heroKey == null;
        heroKey = key;
        if (first || reduced) {
            heroFront.setImageDrawable(art);
            heroFront.setAlpha(0.65f);
            return;
        }
        Ui.CoverImageView incoming = heroBack;
        heroBack = heroFront;
        heroFront = incoming;
        incoming.setImageDrawable(art);
        incoming.animate().alpha(0.65f).setDuration(600).start();
        heroBack.animate().alpha(0f).setDuration(600).start();
    }

    // ---- Ancient One picker -------------------------------------------------------------------

    /** A scrolling strip on a phone; on a tablet every Ancient One in play at once, in a grid. */
    private View picker() {
        if (tablet) {
            GridLayout grid = new GridLayout(a);
            grid.setColumnCount(rail ? 6 : 7);
            grid.setPadding(dp(12), dp(8), dp(12), dp(4));
            aoRow = grid;
            return grid;
        }
        HorizontalScrollView sv = new HorizontalScrollView(a);
        sv.setHorizontalScrollBarEnabled(false);
        sv.setClipToPadding(false);
        sv.setPadding(dp(16), dp(6), dp(16), dp(4));
        aoRow = Ui.row(a);
        sv.addView(aoRow, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        return sv;
    }

    /** Equal grid columns, each cell as tall as its row so the selection tint lines up. */
    private ViewGroup.LayoutParams cellParams() {
        if (!tablet) {
            return Ui.lp(dp(CELL_DP), ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        GridLayout.LayoutParams lp = new GridLayout.LayoutParams(
                GridLayout.spec(GridLayout.UNDEFINED, GridLayout.FILL),
                GridLayout.spec(GridLayout.UNDEFINED, GridLayout.FILL, 1f));
        lp.width = 0;
        lp.setMargins(dp(3), dp(3), dp(3), dp(3));
        return lp;
    }

    /**
     * Mirror the spinner. It is the only thing that knows which Ancient Ones the enabled
     * expansions allow, and it is repopulated by the activity's own handlers - so rather than
     * hooking each of them, the row redraws whenever the entries or the selection have moved.
     */
    private boolean syncPicker() {
        SpinnerAdapter ad = spinner.getAdapter();
        if (ad == null) {
            return false;
        }
        int sel = spinner.getSelectedItemPosition();
        // populateSpinner() builds a fresh ArrayAdapter every time, so adapter identity is an
        // exact - and, on the frames where nothing moved, allocation-free - test for the entries.
        boolean sameEntries = ad == lastAdapter;
        if (sameEntries && sel == lastSelection) {
            return false;
        }
        lastAdapter = ad;
        lastSelection = sel;

        int n = ad.getCount();
        List<String> entries = new ArrayList<String>(n);
        for (int i = 0; i < n; i++) {
            entries.add(String.valueOf(ad.getItem(i)));
        }

        if (!sameEntries) {
            aoRow.removeAllViews();
            for (int i = 0; i < n; i++) {
                aoRow.addView(cell(entries.get(i), i), cellParams());
            }
        }
        for (int i = 0; i < aoRow.getChildCount(); i++) {
            mark(aoRow.getChildAt(i), i == sel);
        }
        if (sel >= 0 && sel < n) {
            String key = entries.get(sel);
            // Entry 0 is the Random cell the activity inserts, localized; the rest are AO keys.
            setHero(sel == 0 ? "Azathoth" : key);
            CharSequence where = sel == 0 ? Ui.str(a, "rd_ao_random_sub") : expansionOf(key);
            // The side panel names the pick too: the grid it was made in is across the screen.
            subline.setText(rail
                    ? (sel == 0 ? key : Ui.str(a, "rd_ao_" + Fx.slug(key))) + "  ·  " + where
                    : where);
        }
        return !sameEntries;
    }

    private CharSequence expansionOf(String aoKey) {
        for (String[] e : AO_EXPANSION) {
            if (e[0].equals(aoKey)) {
                CharSequence s = labels.get(e[1]);
                return s == null ? "" : s;
            }
        }
        return "";
    }

    private View cell(String entry, final int index) {
        LinearLayout cell = new LinearLayout(a);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setGravity(Gravity.CENTER_HORIZONTAL);
        cell.setPadding(dp(4), dp(8), dp(4), dp(8));

        FrameLayout art = new FrameLayout(a);
        int size = dp(tablet ? TABLET_PORTRAIT_DP : PORTRAIT_DP);
        if (index == 0) {
            TextView q = Ui.text(a, "?", tablet ? 26f : 22f, Ui.TEXT2);
            q.setTypeface(Ui.caslon(a));
            q.setGravity(Gravity.CENTER);
            GradientDrawable dash = Ui.oval(0, Ui.MUTED, 0);
            dash.setStroke(dp(1), Ui.MUTED, dp(4), dp(4));
            q.setBackground(dash);
            art.addView(q, new FrameLayout.LayoutParams(size, size));
        } else {
            Ui.CoverImageView img = new Ui.CoverImageView(a, 0.20f);
            img.setImageDrawable(Ui.drawable(a, "rd_ao_" + Fx.slug(entry) + "_sm"));
            Ui.circle(img);
            art.addView(img, new FrameLayout.LayoutParams(size, size));
        }
        View ring = new View(a);
        ring.setTag("ring");
        art.addView(ring, new FrameLayout.LayoutParams(size, size));
        cell.addView(art, Ui.lp(size, size));

        // Entry 0 is the activity's own Random label, already localized.
        TextView label = Ui.text(a, index == 0 ? entry
                : Ui.str(a, "rd_ao_" + Fx.slug(entry)), tablet ? 12.5f : 11f, Ui.TEXT2);
        label.setGravity(Gravity.CENTER);
        label.setTag("label");
        LinearLayout.LayoutParams llp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        llp.topMargin = dp(tablet ? 10 : 8);
        cell.addView(label, llp);
        if (tablet && index > 0) {
            // With every portrait on screen, each one says which expansion brought it.
            TextView sub = Ui.text(a, String.valueOf(expansionOf(entry)), 10.5f, Ui.MUTED);
            sub.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams sl = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            sl.topMargin = dp(3);
            cell.addView(sub, sl);
        }

        cell.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                spinner.setSelection(index);
            }
        });
        return cell;
    }

    private void mark(View cell, boolean selected) {
        cell.setBackground(selected ? Ui.rect(Ui.ACCENT_TINT, 0, 0, dp(8)) : null);
        View ring = cell.findViewWithTag("ring");
        if (ring != null) {
            ring.setBackground(Ui.selectionRing(a, selected));
        }
        TextView label = (TextView) cell.findViewWithTag("label");
        if (label != null) {
            label.setTextColor(selected ? Ui.TEXT : Ui.TEXT2);
            label.setTypeface(null, selected ? Typeface.BOLD : Typeface.NORMAL);
        }
    }

    // ---- expansions ---------------------------------------------------------------------------

    /** EXPANSIONS kicker on the left, the All switch on the right; the whole row is the target. */
    private LinearLayout expansionsHeader() {
        LinearLayout row = Ui.row(a);
        row.setPadding(dp(16), 0, dp(16), 0);
        row.addView(Ui.kicker(a, Ui.str(a, "rd_hdr_expansions"), Ui.ACCENT_LIGHT),
                Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView cap = Ui.text(a, Ui.str(a, "rd_all"), 12f, Ui.MUTED);
        LinearLayout.LayoutParams clp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = dp(8);
        row.addView(cap, clp);

        all = new Switch(a);
        all.setShowText(false);
        all.setSplitTrack(false);
        all.setBackground(null);
        all.setPadding(0, 0, 0, 0);
        all.setThumbTextPadding(0);
        // Switch draws the track across max(switchMinWidth, 2 * thumb) - the track drawable's own
        // width is never used - and the theme's switchMinWidth is 96 dp. Both at 36 dp give the
        // design's track; the thumb is 18 dp, the widest that keeps the track from stretching.
        all.setSwitchMinWidth(dp(36));
        all.setTrackDrawable(states(
                sized(Ui.rect(Ui.ACCENT_TINT, Ui.ACCENT, dp(1), dp(7)), dp(36), dp(14)),
                sized(Ui.rect(0, Ui.BORDER, dp(1), dp(7)), dp(36), dp(14))));
        all.setThumbDrawable(states(
                sized(Ui.oval(Ui.ACCENT, 0, 0), dp(18), dp(18)),
                sized(Ui.oval(Ui.MUTED, 0, 0), dp(18), dp(18))));
        all.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton b, boolean on) {
                if (syncing) {
                    return;
                }
                // Only a click runs the layout's own onClick handlers, and those are what
                // enable the add-on checkboxes and repopulate the Ancient One spinner.
                syncing = true;
                for (String[] e : EXPANSIONS) {
                    if (e[2] != null || (!on && "baseBox".equals(e[0]))) {
                        continue;       // add-ons follow their parent; Start needs Base
                    }
                    CheckBox cb = boxes.get(e[0]);
                    if (cb.isEnabled() && cb.isChecked() != on) {
                        cb.performClick();
                    }
                }
                syncing = false;
                syncAll();
            }
        });
        row.addView(all, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                all.performClick();
            }
        });
        return row;
    }

    /** The switch shows on only while every top-level expansion is ticked. */
    private void syncAll() {
        if (all == null || syncing) {
            return;
        }
        boolean every = true;
        for (String[] e : EXPANSIONS) {
            if (e[2] == null && !boxes.get(e[0]).isChecked()) {
                every = false;
                break;
            }
        }
        if (every == all.isChecked()) {
            return;
        }
        syncing = true;
        all.setChecked(every);
        syncing = false;
    }

    private static GradientDrawable sized(GradientDrawable d, int w, int h) {
        d.setSize(w, h);
        return d;
    }

    private static StateListDrawable states(Drawable checked, Drawable unchecked) {
        StateListDrawable d = new StateListDrawable();
        d.addState(new int[]{android.R.attr.state_checked}, checked);
        d.addState(new int[0], unchecked);
        return d;
    }

    /** Add-on rows are this tall; collapse() animates them to it and back. */
    private int childRowDp() {
        return tablet ? 40 : 36;
    }

    private void expansionRows(LinearLayout col) {
        // A tablet splits the list in two, each expansion's add-ons kept beneath it.
        LinearLayout target = col, second = col;
        if (tablet) {
            LinearLayout pair = Ui.row(a);
            pair.setGravity(Gravity.TOP);
            pair.setBaselineAligned(false);
            target = new LinearLayout(a);
            target.setOrientation(LinearLayout.VERTICAL);
            second = new LinearLayout(a);
            second.setOrientation(LinearLayout.VERTICAL);
            pair.addView(target, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            pair.addView(second, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            col.addView(pair, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        for (String[] e : EXPANSIONS) {
            final CheckBox cb = boxes.get(e[0]);
            boolean child = e[2] != null;
            if (SECOND_COLUMN.equals(e[0])) {
                target = second;
            }

            cb.setText("");
            cb.setBackground(null);
            cb.setPadding(0, 0, 0, 0);
            cb.setMinWidth(0);
            cb.setMinHeight(0);
            cb.setMinimumWidth(0);
            cb.setMinimumHeight(0);
            cb.setButtonDrawable(Ui.drawable(a, "rd_checkbox"));
            Ui.detach(cb);

            LinearLayout row = Ui.row(a);
            row.setPadding(dp(child ? 46 : 16), 0, dp(16), 0);
            row.addView(cb, Ui.lp(dp(18), dp(18)));

            if (e[1] != null) {
                ImageView glyph = new ImageView(a);
                glyph.setImageDrawable(Ui.drawable(a, e[1]));
                if (!"rd_elder_sign".equals(e[1])) {
                    // The wiki symbols are black glyphs in a white outline; a flat tint floods
                    // every opaque pixel and loses the interior. Invert instead, as the
                    // prototype's invert(.9) did: channel' = 233 - 0.9*channel, alpha untouched.
                    // Glyph black lands on Ui.TEXT, the outline lands near black in the sky.
                    glyph.setColorFilter(new android.graphics.ColorMatrixColorFilter(new float[]{
                            -0.9f, 0, 0, 0, 233,
                            0, -0.9f, 0, 0, 233,
                            0, 0, -0.9f, 0, 233,
                            0, 0, 0, 1, 0}));
                }
                LinearLayout.LayoutParams glp = Ui.lp(dp(20), dp(20));
                glp.leftMargin = dp(10);
                row.addView(glyph, glp);
            }

            TextView label = Ui.text(a, String.valueOf(labels.get(e[0])),
                    child ? 14f : tablet ? 16f : 15f, child ? Ui.TEXT2 : Ui.TEXT);
            LinearLayout.LayoutParams tlp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            tlp.leftMargin = dp(10);
            row.addView(label, tlp);

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    // performClick() ignores the enabled flag; the row must not.
                    if (cb.isEnabled()) {
                        cb.performClick();
                    }
                }
            });
            target.addView(row, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(child ? childRowDp() : tablet ? 46 : 42)));
            rows.put(e[0], row);
        }

        for (String[] e : EXPANSIONS) {
            if (e[2] != null) {
                boolean on = boxes.get(e[2]).isChecked();
                rows.get(e[0]).setVisibility(on ? View.VISIBLE : View.GONE);
                // The layout ships these disabled and only the parent's onClick re-enables them,
                // so a rotation with the parent checked would leave a live row that does nothing.
                boxes.get(e[0]).setEnabled(on);
            }
            final String key = e[0];
            boxes.get(key).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton b, boolean checked) {
                    pop(b, checked);
                    for (String[] child : EXPANSIONS) {
                        if (key.equals(child[2])) {
                            collapse(rows.get(child[0]), checked);
                            boxes.get(child[0]).setEnabled(checked);
                        }
                    }
                    syncAll();      // hand taps, the app's cascades and the state restore
                }
            });
        }
    }

    private void pop(View v, boolean checked) {
        if (!checked || reduced) {
            return;
        }
        v.setScaleX(0.6f);
        v.setScaleY(0.6f);
        v.animate().scaleX(1f).scaleY(1f).setDuration(250)
                .setInterpolator(new OvershootInterpolator(3f)).start();
    }

    private void collapse(final View row, final boolean show) {
        final int full = dp(childRowDp());
        final ViewGroup.LayoutParams lp = row.getLayoutParams();
        if (reduced) {
            lp.height = full;
            row.setAlpha(1f);
            row.setVisibility(show ? View.VISIBLE : View.GONE);
            row.requestLayout();
            return;
        }
        // Toggling the parent twice inside 280 ms otherwise leaves a collapse finishing after an
        // expand, hiding the row while its parent is checked. The row's tag holds its animator.
        if (row.getTag() instanceof ValueAnimator) {
            ((ValueAnimator) row.getTag()).cancel();
        }
        int from = row.getVisibility() == View.VISIBLE ? lp.height : 0;
        ValueAnimator va = ValueAnimator.ofInt(from, show ? full : 0);
        va.setDuration(280);
        va.setInterpolator(new PathInterpolator(.2f, .8f, .2f, 1f));
        row.setVisibility(View.VISIBLE);
        row.setTag(va);
        va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                lp.height = (Integer) v.getAnimatedValue();
                row.setAlpha(lp.height / (float) full);
                row.requestLayout();
            }
        });
        final boolean[] cancelled = {false};
        va.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationCancel(Animator anim) {
                cancelled[0] = true;
            }

            @Override
            public void onAnimationEnd(Animator anim) {
                if (cancelled[0] || show) {
                    return;
                }
                row.setVisibility(View.GONE);
                lp.height = full;
                row.setAlpha(1f);
            }
        });
        va.start();
    }

    // ---- footer -------------------------------------------------------------------------------

    private LinearLayout actions(final Button start, Button cont) {
        Ui.detach(start);
        Ui.detach(cont);
        button(start, true);
        button(cont, false);

        LinearLayout bar = Ui.row(a);
        bar.setPadding(dp(16), dp(8), dp(16), dp(14));
        int height = dp(tablet ? 52 : 44);
        bar.addView(start, Ui.lp(0, height, 2f));
        LinearLayout.LayoutParams clp = Ui.lp(0, height, 1f);
        clp.leftMargin = dp(8);
        bar.addView(cont, clp);

        start.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(final View v) {
                v.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        startGame(v);
                    }
                }, 120);
            }
        });
        return bar;
    }

    /** Iris to black, hand over to the activity's own startGame, let Main iris open. */
    private void startGame(final View v) {
        final ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
        IrisView.close(content, new Runnable() {
            @Override
            public void run() {
                Ui.irisPending = true;
                ((Setup) a).startGame(v);
                a.overridePendingTransition(0, 0);
                // Setup stays under Main; drop the black once Main covers it. If startGame only
                // raised "choose an expansion", this is what clears the screen again.
                content.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        for (int i = content.getChildCount() - 1; i >= 0; i--) {
                            if (content.getChildAt(i) instanceof IrisView) {
                                content.removeViewAt(i);
                            }
                        }
                        Ui.irisPending = false;
                    }
                }, 600);
            }
        });
    }

    private void button(Button b, boolean primary) {
        b.setBackground(Ui.rect(0, primary ? Ui.ACCENT : Ui.BORDER, dp(1), dp(8)));
        b.setTextColor(primary ? Ui.ACCENT : Ui.TEXT);
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, tablet ? 16f : 14f);
        b.setAllCaps(false);
        b.setPadding(0, 0, 0, 0);
        b.setMinWidth(0);
        b.setMinHeight(0);
    }

    // ---- misc ---------------------------------------------------------------------------------

    private View pad(View v) {
        v.setPadding(dp(16), v.getPaddingTop(), dp(16), v.getPaddingBottom());
        return v;
    }

    private void hide(LinearLayout col, View v) {
        Ui.detach(v);
        v.setVisibility(View.GONE);
        col.addView(v, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0));
    }
}
