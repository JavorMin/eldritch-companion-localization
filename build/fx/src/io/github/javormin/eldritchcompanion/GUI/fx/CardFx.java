package io.github.javormin.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.StyleSpan;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import android.support.v4.view.ViewPager;

import java.util.List;

import io.github.javormin.eldritchcompanion.Card;
import io.github.javormin.eldritchcompanion.Decks;
import io.github.javormin.eldritchcompanion.GUI.DeckGallery;

/**
 * The card screen: a parchment page under a dark deck header, over the language footer and the
 * Elder Sign terms toggle. On a tablet the page is a sheet on the dark table with its prose held
 * to a readable measure, and on its side a region card's three stations stand side by side.
 *
 * <p>Hooked from GUI.DeckGallery.onCreate, which GUI.DiscardGallery inherits - the discard pile is
 * this screen with a Remove action and no footer art. The gallery's ViewPager and its CardView
 * fragments are untouched: each page keeps the six TextViews the fragment writes into, so the
 * app's own {@code refreshText} still finds them by id after a language or terms switch. This
 * class only rearranges them, and reveals them through the glyph animation when they change.
 */
public final class CardFx {

    // The game's parchment palette (design README, "Design tokens").
    private static final int PAPER = 0xffefe6d3;
    private static final int INK = 0xff2a2420;
    private static final int INK_MUTED = 0xff6b5f48;
    private static final int RULE = 0xff8a7a5a;
    private static final int PANEL_INK = 0xff4a3f30;
    private static final int PANEL_BG = 0x148a7a5a;

    private static final String GLOSS_TAG = "rd_gloss";
    private static final String GLOSS_LABEL_TAG = "rd_gloss_label";
    private static final String KICKER_TAG = "rd_kicker";

    /** Marks the section a single-card deck prints instead of a station name. */
    private static final String PASS = "PASS";

    /**
     * One deck's page. Hue is the header bar; the footer art follows the prototype's FOOT table
     * (height, opacity, focal point, and contain for the two backs that must not be cropped).
     */
    private static final class D {
        final String key, title, art;
        final int hue, footHeight;
        final float footAlpha, footFocus;
        final boolean footContain;

        D(String key, String title, String art, int hue,
          int footHeight, float footAlpha, float footFocus, boolean footContain) {
            this.key = key;
            this.title = title;
            this.art = art;
            this.hue = hue;
            this.footHeight = footHeight;
            this.footAlpha = footAlpha;
            this.footFocus = footFocus;
            this.footContain = footContain;
        }
    }

    private static final D[] DECKS = {
            new D("AMERICAS", "rd_deck_americas", "americas", 0xff3ddc6a, 190, .28f, 1f, false),
            new D("EUROPE", "rd_deck_europe", "europe", 0xffffa447, 190, .28f, 1f, false),
            new D("ASIA", "rd_deck_asia", "asia", 0xffc07dff, 190, .28f, 1f, false),
            new D("GENERAL", "rd_deck_general", "general", 0xffe9e9ed, 190, .25f, 1f, false),
            new D("ANTARCTICA-WEST", "rd_deck_ant_west", "mountain", 0xffd4b3d7,
                    190, .28f, 1f, false),
            new D("ANTARCTICA-EAST", "rd_deck_ant_east", "outpost", 0xffd4b32e,
                    190, .28f, 1f, false),
            new D("ANTARCTICA-RESEARCH", "rd_deck_ant_research", "ant_research", 0xffe08a4a,
                    280, .40f, .3f, false),
            new D("AFRICA", "rd_deck_africa", "africa", 0xffd99a3a, 190, .28f, 1f, false),
            new D("EGYPT", "rd_deck_egypt", "egypt", 0xfff0564e, 190, .28f, 1f, false),
            new D("DREAMLANDS", "rd_deck_dreamlands", "dreamlands", 0xffbcdc4d,
                    190, .28f, 1f, false),
            new D("GATE", "rd_deck_gate", "gate", Ui.ACCENT, 300, .45f, .5f, false),
            new D("EXPEDITION", "rd_deck_expedition", "expedition", 0xffe3c15a,
                    240, .30f, .5f, true),
            new D("RESEARCH", "rd_deck_research", "research", 0xffe9e9ed, 280, .40f, .6f, false),
            new D("MYSTIC_RUINS", "rd_deck_mystic", "mystic_ruins", 0xff4f8dff,
                    170, .35f, .22f, false),
            new D("DREAM-QUEST", "rd_deck_dreamq", "dream_quest", 0xfff07ad0,
                    260, .35f, .5f, true),
            new D("DISASTER", "rd_deck_disaster", "disaster", 0xffe0282f, 320, .50f, .5f, false),
            new D("DEVASTATION", "rd_deck_devastation", "devastation", 0xffe8a877,
                    300, .40f, 1f, false),
            new D("SPECIAL-1", "rd_deck_special", "general", 0xff7fd0c6, 190, .25f, 1f, false),
            new D("SPECIAL-2", "rd_deck_special", "general", 0xff4fd18d, 190, .25f, 1f, false),
            new D("SPECIAL-3", "rd_deck_special", "general", 0xff35c47f, 190, .25f, 1f, false),
            // The discard pile mixes decks, so it takes a neutral bar and no footer art.
            new D("DISCARD", "rd_deck_discard", "general", 0xff595d6c, 0, 0f, 1f, false),
    };

    private static D deck(String key) {
        for (D d : DECKS) {
            if (d.key.equals(key)) {
                return d;
            }
        }
        return DECKS[0];
    }

    // Tablets: the page is a sheet on the dark table, its prose held to a readable measure.
    private static final int SHEET_RADIUS_DP = 14;
    private static final int SHEET_MARGIN_DP = 28;
    private static final int MEASURE_DP = 600;

    private final Activity a;
    private final boolean reduced;
    /** Tablet; tablet on its side (a region card's three stations side by side). */
    private final boolean tablet, rail;
    private final String key;
    private final D d;
    private final boolean discardPile;

    private ViewGroup content;
    private ViewPager pager;
    private FrameLayout host;
    private ViewGroup langRow;
    private Button toggle;
    private ImageView thumb;
    private TextView title, meta, shuffleBtn, discardBtn;
    private View bookBtn;
    private ImageView bookIcon;
    private boolean glossOpen;
    private String termsMap;
    private Reveal running;

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "CardFx.attach " + a.getClass().getSimpleName());
        Ui.orient(a);
        new CardFx(a).build();
    }

    private CardFx(Activity a) {
        this.a = a;
        this.reduced = Ui.reducedMotion(a);
        this.tablet = Ui.tablet(a);
        this.rail = Ui.landscape(a);
        String extra = a.getIntent().getStringExtra("DECK");
        this.key = extra == null ? DECKS[0].key : extra;
        this.d = deck(this.key);
        this.discardPile = "DISCARD".equals(this.key);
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
            a.getActionBar().hide();          // the header carries the deck name and the actions
        }
        termsMap = Ui.str(a, "rd_terms_map");
        content = (ViewGroup) a.findViewById(android.R.id.content);
        pager = (ViewPager) find("viewpager");

        View langEn = find("zLangEn");
        langRow = langEn == null ? null : (ViewGroup) langEn.getParent();
        toggle = (Button) find("zGlossaryToggle");
        if (toggle != null) {
            Ui.detach(toggle);                // out of the segmented control, into its own slot
        }

        LinearLayout outer = (LinearLayout) content.getChildAt(0);
        Ui.detach(pager);
        if (langRow != null) {
            Ui.detach(langRow);
        }
        outer.removeAllViews();
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setBackgroundColor(Ui.BG);

        outer.addView(header(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        View bar = new View(a);
        bar.setBackgroundColor(d.hue);
        outer.addView(bar, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(3)));

        host = new FrameLayout(a);
        host.addView(pager, cover());
        LinearLayout.LayoutParams hlp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        if (tablet) {
            // The parchment as the one light object on the table: a sheet with a shadow.
            hlp.topMargin = dp(20);
            hlp.leftMargin = dp(SHEET_MARGIN_DP);
            hlp.rightMargin = dp(SHEET_MARGIN_DP);
            if (langRow == null) {
                hlp.bottomMargin = dp(SHEET_MARGIN_DP);
            }
            Ui.round(host, dp(SHEET_RADIUS_DP));
            host.setElevation(dp(14));
        }
        outer.addView(host, hlp);

        if (langRow != null) {
            outer.addView(footer(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        // Each page is skinned as the pager adds it. The adapter is set after this hook, so this
        // listener is in place before the first page exists.
        pager.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
            @Override
            public void onChildViewAdded(View parent, View child) {
                skin(child);
            }

            @Override
            public void onChildViewRemoved(View parent, View child) {
            }
        });

        content.post(new Runnable() {
            @Override
            public void run() {
                ready();
            }
        });
    }

    /** After onCreate: the pager has its adapter and the footer has been styled. */
    private void ready() {
        if (a.isFinishing()) {
            return;                           // an empty deck toasts and finishes in onCreate
        }
        final ViewPager.OnPageChangeListener inner = (ViewPager.OnPageChangeListener) a;
        pager.setOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrolled(int position, float offset, int offsetPixels) {
                inner.onPageScrolled(position, offset, offsetPixels);
            }

            @Override
            public void onPageSelected(int position) {
                inner.onPageSelected(position);
                page(position);
            }

            @Override
            public void onPageScrollStateChanged(int state) {
                inner.onPageScrollStateChanged(state);
            }
        });
        page(pager.getCurrentItem());
        if (langRow != null) {
            Ui.segmented(langRow);
            styleTerms();
        }
        flipIn();
    }

    private FrameLayout.LayoutParams cover() {
        return new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    // ---- header -------------------------------------------------------------------------------

    private LinearLayout header() {
        LinearLayout bar = Ui.row(a);
        bar.setBackgroundColor(Ui.BG);
        if (tablet) {
            bar.setPadding(dp(12), dp(14), dp(18), dp(10));
        } else {
            bar.setPadding(dp(8), dp(14), dp(12), dp(8));
        }
        int touch = dp(tablet ? 44 : 36);

        View backBtn = iconButton("rd_ic_arrow_left", 24, dp(36), new Runnable() {
            @Override
            public void run() {
                back();
            }
        });
        // The header replaces the ActionBar's Up button, which came with its own description.
        backBtn.setContentDescription(Ui.str(a, "rd_back"));
        bar.addView(backBtn, Ui.lp(touch, touch));

        thumb = new Ui.CoverImageView(a, 0f);
        thumb.setImageDrawable(art(d.art));
        Ui.round(thumb, dp(2));
        LinearLayout.LayoutParams tlp = tablet ? Ui.lp(dp(24), dp(34)) : Ui.lp(dp(22), dp(32));
        tlp.leftMargin = dp(8);
        bar.addView(thumb, tlp);

        LinearLayout names = new LinearLayout(a);
        names.setOrientation(LinearLayout.VERTICAL);
        title = Ui.text(a, deckTitle(), tablet ? 17f : 15f, Ui.TEXT);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setSingleLine(true);
        title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        names.addView(title, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        meta = Ui.text(a, "", tablet ? 12.5f : 11f, Ui.MUTED);
        LinearLayout.LayoutParams mlp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        mlp.topMargin = dp(2);
        names.addView(meta, mlp);
        LinearLayout.LayoutParams nlp = Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        nlp.leftMargin = dp(8);
        bar.addView(names, nlp);

        int ghostHeight = dp(tablet ? 44 : 32);
        if (discardPile) {
            discardBtn = ghost("rd_remove", new Runnable() {
                @Override
                public void run() {
                    menu("menu_discard_pile", "action_remove_card");
                }
            });
            bar.addView(discardBtn, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ghostHeight));
        } else {
            shuffleBtn = ghost("rd_shuffle", new Runnable() {
                @Override
                public void run() {
                    shuffle();
                }
            });
            bar.addView(shuffleBtn, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ghostHeight));
            discardBtn = ghost("rd_discard", new Runnable() {
                @Override
                public void run() {
                    discardCard();
                }
            });
            bar.addView(discardBtn, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ghostHeight));
        }

        bookBtn = iconButton("rd_ic_book", 18, dp(32), new Runnable() {
            @Override
            public void run() {
                toggleGlossary();
            }
        });
        bookIcon = (ImageView) ((ViewGroup) bookBtn).getChildAt(0);
        bookBtn.setContentDescription(Ui.str(a, "rd_glossary"));
        showBook(true);                      // corrected by the first page()
        bar.addView(bookBtn, tablet ? Ui.lp(touch, touch) : Ui.lp(dp(36), dp(32)));
        return bar;
    }

    /**
     * The Book button only appears where it has something to open: a language with skill terms of
     * its own, and a card that actually prints one.
     */
    private void showBook(boolean hasEntries) {
        bookBtn.setVisibility(!termsMap.isEmpty() && hasEntries ? View.VISIBLE : View.GONE);
    }

    private View iconButton(String drawable, int sizeDp, int height, Runnable action) {
        FrameLayout f = new FrameLayout(a);
        ImageView icon = new ImageView(a);
        icon.setImageDrawable(Ui.drawable(a, drawable));
        f.addView(icon, new FrameLayout.LayoutParams(dp(sizeDp), dp(sizeDp), Gravity.CENTER));
        Ui.tap(f, dp(8), 120, action);
        return f;
    }

    private TextView ghost(String stringName, Runnable action) {
        TextView t = Ui.text(a, Ui.str(a, stringName), tablet ? 15f : 12f, Ui.TEXT);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(tablet ? 12 : 8), 0, dp(tablet ? 12 : 8), 0);
        Ui.tap(t, dp(8), 120, action);
        return t;
    }

    private String deckTitle() {
        if (key.startsWith("SPECIAL-")) {
            return Ui.str(a, d.title) + key.substring(key.indexOf('-'));
        }
        return Ui.str(a, d.title);
    }

    private Drawable art(String name) {
        return Ui.drawable(a, "rd_deck_" + name);
    }

    /** Header meta for the page on screen, and - in the discard pile - its own deck's back. */
    private void page(int index) {
        List cards = Decks.CARDS.getDeck(key);
        if (cards == null || cards.isEmpty()) {
            return;
        }
        if (index >= cards.size()) {
            index = cards.size() - 1;
        }
        Card card = (Card) cards.get(index);
        title.setText(deckTitle());
        meta.setText(Ui.str(a, "rd_card") + " " + card.ID + "  ·  "
                + Fx.left(cards.size(), index) + " " + Ui.str(a, "rd_left"));
        if (discardPile) {
            thumb.setImageDrawable(art(deck(card.region).art));
        }
        View page = pageOf(card.ID);
        showBook(page != null && fill(page) > 0);
    }

    /** The live page showing a card, found by the id it prints. */
    private View pageOf(String id) {
        for (int i = 0; i < pager.getChildCount(); i++) {
            View page = pager.getChildAt(i);
            TextView idBox = (TextView) page.findViewById(Ui.resId(a, "id", "idBox"));
            if (idBox != null && id.contentEquals(idBox.getText())) {
                return page;
            }
        }
        return null;
    }

    // ---- footer -------------------------------------------------------------------------------

    private LinearLayout footer() {
        LinearLayout row = Ui.row(a);
        row.setBackgroundColor(Ui.BG);
        if (tablet) {
            // A centred control under the sheet, not a bar across the whole table.
            row.setGravity(Gravity.CENTER);
            row.setPadding(dp(16), dp(16), dp(16), dp(18));
            row.addView(langRow, Ui.lp(dp(330), dp(40)));
        } else {
            row.setPadding(dp(16), dp(8), dp(16), dp(14));
            row.addView(langRow, Ui.lp(0, dp(36), 1f));
        }
        if (toggle != null) {
            LinearLayout.LayoutParams lp = tablet ? Ui.lp(dp(56), dp(40)) : Ui.lp(dp(52), dp(36));
            lp.leftMargin = dp(8);
            row.addView(toggle, lp);
            Ui.tap(toggle, dp(8), 0, new Runnable() {
                @Override
                public void run() {
                    switchTerms();
                }
            });
        }
        lang("zLangEn", "en");
        lang("zLangRu", "ru");
        lang("zLangBg", "bg");
        return row;
    }

    /**
     * The footer's own handlers are replaced so the switch can be wrapped in a glyph reveal. The
     * activity's method still does the work; this only snapshots the strings around it.
     */
    private void lang(String id, final String code) {
        // Searched inside the footer, not the activity: it is not back in the tree yet.
        View b = langRow.findViewById(Ui.resId(a, "id", id));
        if (b != null) {
            Ui.tap(b, dp(6), 0, new Runnable() {
                @Override
                public void run() {
                    switchLang(code);
                }
            });
        }
    }

    private void switchLang(String code) {
        Reveal reveal = start();
        // A switch into a localized language is a fresh start: native terms, as the design has it.
        a.getSharedPreferences("app", 0).edit().putBoolean("glossary_on", true).commit();
        DeckGallery g = (DeckGallery) a;
        if ("ru".equals(code)) {
            g.setLangRu(langRow);
        } else if ("bg".equals(code)) {
            g.setLangBg(langRow);
        } else {
            g.setLangEn(langRow);
        }
        termsMap = Ui.str(a, "rd_terms_map");
        relabel();
        Ui.segmented(langRow);
        styleTerms();
        reveal.play(19, false);
    }

    private void switchTerms() {
        if (!toggle.isEnabled()) {
            return;                           // English has no terms to switch
        }
        Reveal reveal = start();
        ((DeckGallery) a).setGlossaryToggle(toggle);
        styleTerms();
        fillGlossary();
        reveal.play(12, true);
    }

    /** A reveal that takes over from the one in flight, so the older one cannot outlive it. */
    private Reveal start() {
        if (running != null) {
            running.stop();
        }
        running = new Reveal();
        running.snap(content);
        return running;
    }

    /** Re-read every string this screen owns, after the locale changed under it. */
    private void relabel() {
        for (int i = 0; i < pager.getChildCount(); i++) {
            TextView kick = (TextView) pager.getChildAt(i).findViewWithTag(KICKER_TAG);
            if (kick != null) {
                kick.setText(Ui.upper(a, deckTitle()));
            }
        }
        page(pager.getCurrentItem());
        if (shuffleBtn != null) {
            shuffleBtn.setText(Ui.str(a, "rd_shuffle"));
        }
        discardBtn.setText(Ui.str(a, discardPile ? "rd_remove" : "rd_discard"));
        bookBtn.setContentDescription(Ui.str(a, "rd_glossary"));
        fillGlossary();
    }

    /**
     * The Elder Sign toggle: filled accent on native terms, outlined on English ones, and at 45%
     * when the app's own styleFooter has disabled it because the language is English.
     */
    private void styleTerms() {
        if (toggle == null) {
            return;
        }
        boolean on = a.getSharedPreferences("app", 0).getBoolean("glossary_on", true);
        boolean enabled = toggle.isEnabled();
        Drawable glyph = Ui.drawable(a, "rd_elder_sign").mutate();
        glyph.setColorFilter(on ? Ui.BG : Ui.ACCENT, PorterDuff.Mode.SRC_IN);
        LayerDrawable l = new LayerDrawable(new Drawable[]{
                Ui.rect(on ? Ui.ACCENT : 0, on ? Ui.ACCENT : Ui.BORDER, dp(1), dp(8)), glyph});
        l.setLayerInset(1, dp(15), dp(7), dp(15), dp(7));
        toggle.setText("");
        toggle.setBackground(l);
        toggle.setAlpha(enabled ? 1f : 0.45f);
    }

    // ---- one page -----------------------------------------------------------------------------

    private void skin(View page) {
        // The pager's child is the fragment's view inside the support library's NoSaveState
        // wrapper, so the page is found by the layout's own id rather than by its type.
        ScrollView scroll = (ScrollView) page.findViewById(Ui.resId(a, "id", "cardScroll"));
        if (scroll == null || page.findViewWithTag(GLOSS_TAG) != null) {
            return;
        }
        RelativeLayout p = (RelativeLayout) scroll.getParent();
        LinearLayout col = (LinearLayout) scroll.getChildAt(0);
        TextView idBox = (TextView) p.findViewById(Ui.resId(a, "id", "idBox"));
        TextView[] names = {text(p, "topName"), text(p, "middleName"), text(p, "bottomName")};
        TextView[] bodies = {text(p, "topEncounter"), text(p, "middleEncounter"),
                text(p, "bottomEncounter")};

        p.setPadding(0, 0, 0, 0);
        p.setBackgroundColor(PAPER);
        ImageView paper = new ImageView(a);
        paper.setImageDrawable(Ui.drawable(a, "rd_paper"));
        paper.setScaleType(ImageView.ScaleType.CENTER_CROP);
        p.addView(paper, 0, new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        if (!discardPile && d.footHeight > 0) {
            RelativeLayout.LayoutParams flp = new RelativeLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(d.footHeight * (tablet ? 1.6f : 1f)));
            flp.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM);
            p.addView(footArt(), 1, flp);
        }

        RelativeLayout.LayoutParams slp = new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        scroll.setLayoutParams(slp);
        if (tablet) {
            scroll.setPadding(dp(34), dp(30), dp(34), dp(120));
        } else {
            scroll.setPadding(dp(22), dp(22), dp(22), dp(120));
        }
        scroll.setClipToPadding(false);

        Ui.detach(idBox);
        col.removeAllViews();

        // A single-card deck prints the card's own name and the loader's PASS / FAIL markers where
        // a region deck prints three stations - which is the same test the fragment itself makes.
        boolean single = PASS.contentEquals(names[1].getText());
        // On its side a tablet sets a region card's three stations side by side across the sheet;
        // otherwise a tablet centres the prose in a column of readable measure.
        boolean columns = rail && !single;
        if (tablet && !columns) {
            col.setLayoutParams(new FrameLayout.LayoutParams(measure(),
                    ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER_HORIZONTAL));
        }

        col.addView(glossaryPanel(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        if (single) {
            col.addView(singleHead(names[0]), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            for (int i = 0; i < 3; i++) {
                if (i > 0) {
                    col.addView(kicker(names[i]), gap(tablet ? 26 : 18));
                }
                body(bodies[i], true);
                col.addView(bodies[i], gap(i == 0 ? (tablet ? 22 : 12) : (tablet ? 8 : 4)));
            }
        } else if (columns) {
            LinearLayout three = new LinearLayout(a);
            three.setOrientation(LinearLayout.HORIZONTAL);
            three.setBaselineAligned(false);
            for (int i = 0; i < 3; i++) {
                if (i > 0) {
                    View rule = new View(a);
                    rule.setBackgroundColor(0x478a7a5a);         // RULE at 28%
                    three.addView(rule, Ui.lp(dp(1), ViewGroup.LayoutParams.MATCH_PARENT));
                }
                LinearLayout station = station(names[i], bodies[i], i, true);
                station.setPadding(i == 0 ? 0 : dp(28), 0, i == 2 ? 0 : dp(28), 0);
                three.addView(station, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            }
            col.addView(three, gap(4));
        } else {
            for (int i = 0; i < 3; i++) {
                col.addView(station(names[i], bodies[i], i, false), gap(i == 0 ? 4 : 18));
            }
        }

        idBox.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        idBox.setTextColor(INK_MUTED);
        idBox.setGravity(Gravity.END);
        col.addView(idBox, gap(18));

        fill(p);
    }

    private TextView text(View page, String id) {
        return (TextView) page.findViewById(Ui.resId(a, "id", id));
    }

    /** The prose column on a tablet: MEASURE_DP, or the sheet inside its padding if narrower. */
    private int measure() {
        int sheet = a.getResources().getConfiguration().screenWidthDp
                - 2 * SHEET_MARGIN_DP - 2 * 34;
        return dp(Math.min(MEASURE_DP, sheet));
    }

    private LinearLayout.LayoutParams gap(int top) {
        LinearLayout.LayoutParams lp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(top);
        return lp;
    }

    /** Centred kicker, card name and fading rule: the head of a single-card deck's page. */
    private LinearLayout singleHead(TextView name) {
        LinearLayout head = new LinearLayout(a);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setGravity(Gravity.CENTER_HORIZONTAL);
        TextView kick = Ui.kicker(a, deckTitle(), INK_MUTED);
        kick.setLetterSpacing(0.14f);
        kick.setTag(KICKER_TAG);
        head.addView(kick, Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, tablet ? 40f : 28f);
        name.setTextColor(INK);
        name.setTypeface(Ui.caslon(a));
        name.setGravity(Gravity.CENTER);
        head.addView(name, gap(tablet ? 8 : 6));

        GradientDrawable line = new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0x008a7a5a, RULE, 0x008a7a5a});
        View rule = new View(a);
        rule.setBackground(line);
        LinearLayout.LayoutParams rlp = Ui.lp(dp(140), dp(1));
        rlp.topMargin = dp(10);
        head.addView(rule, rlp);
        return head;
    }

    /** PASS / FAIL, as the design's small tracked label rather than a station name. */
    private TextView kicker(TextView name) {
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, tablet ? 11f : 10f);
        name.setTextColor(INK_MUTED);
        name.setLetterSpacing(0.1f);
        name.setTypeface(Typeface.DEFAULT);
        name.setGravity(Gravity.CENTER);
        return name;
    }

    /**
     * A region card's section: round map token, station name in the display face, body. As one of
     * three columns the body runs under the token and name rather than beside the token.
     */
    private LinearLayout station(TextView name, TextView bodyText, int slot, boolean column) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);

        String map = discardPile ? null : Fx.mapKey(key, slot);
        Drawable token = map == null ? null : Ui.drawable(a, "rd_map_" + map);
        if (token != null) {
            FrameLayout holder = new FrameLayout(a);
            ImageView thumbnail = new ImageView(a);
            thumbnail.setImageDrawable(token);
            thumbnail.setScaleType(ImageView.ScaleType.CENTER_CROP);
            Ui.circle(thumbnail);
            holder.addView(thumbnail, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            View ring = new View(a);           // the design's 1 dp rule-coloured ring
            ring.setBackground(Ui.oval(0, RULE, dp(1)));
            holder.addView(ring, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            LinearLayout.LayoutParams ilp = tablet ? Ui.lp(dp(60), dp(60)) : Ui.lp(dp(56), dp(56));
            ilp.rightMargin = dp(tablet ? 16 : 12);
            row.addView(holder, ilp);
        }

        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, tablet ? 28f : 24f);
        name.setTextColor(INK);
        name.setTypeface(Ui.caslon(a));
        name.setGravity(Gravity.START);
        body(bodyText, false);
        if (column) {
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.addView(name, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            LinearLayout station = new LinearLayout(a);
            station.setOrientation(LinearLayout.VERTICAL);
            station.addView(row, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            station.addView(bodyText, gap(14));
            return station;
        }

        LinearLayout textCol = new LinearLayout(a);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(name, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams blp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.topMargin = dp(4);
        textCol.addView(bodyText, blp);
        row.addView(textCol, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        return row;
    }

    /**
     * Encounter prose. The background is left alone: the fragment paints the section the card was
     * encountered at, and that marking is the discard pile's whole point.
     */
    private void body(TextView t, boolean centre) {
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, tablet ? (centre ? 16.5f : 15.5f) : 13.5f);
        t.setTextColor(INK);
        t.setLineSpacing(0f, 1.5f);
        t.setPadding(0, 0, 0, 0);
        t.setGravity(centre ? Gravity.CENTER_HORIZONTAL : Gravity.START);
    }

    // ---- glossary -----------------------------------------------------------------------------

    private LinearLayout glossaryPanel() {
        LinearLayout g = new LinearLayout(a);
        g.setOrientation(LinearLayout.VERTICAL);
        g.setTag(GLOSS_TAG);
        g.setBackground(Ui.rect(PANEL_BG, RULE, dp(1), dp(8)));
        g.setPadding(dp(14), dp(12), dp(14), dp(12));

        LinearLayout head = Ui.row(a);
        ImageView icon = new ImageView(a);
        Drawable book = Ui.drawable(a, "rd_ic_book").mutate();
        book.setColorFilter(INK_MUTED, PorterDuff.Mode.SRC_IN);
        icon.setImageDrawable(book);
        head.addView(icon, Ui.lp(dp(16), dp(16)));
        TextView label = Ui.kicker(a, Ui.str(a, "rd_glossary"), INK_MUTED);
        label.setTag(GLOSS_LABEL_TAG);
        LinearLayout.LayoutParams llp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        llp.leftMargin = dp(8);
        head.addView(label, llp);
        g.addView(head, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        return g;
    }

    /** Rebuild every live page's panel: the tokens change with the language and the terms mode. */
    private void fillGlossary() {
        for (int i = 0; i < pager.getChildCount(); i++) {
            fill(pager.getChildAt(i));
        }
    }

    private int fill(View page) {
        LinearLayout g = (LinearLayout) page.findViewWithTag(GLOSS_TAG);
        if (g == null) {
            return 0;
        }
        while (g.getChildCount() > 1) {
            g.removeViewAt(1);
        }
        TextView label = (TextView) g.findViewWithTag(GLOSS_LABEL_TAG);
        label.setText(Ui.upper(a, Ui.str(a, "rd_glossary")));
        StringBuilder all = new StringBuilder();
        for (String id : new String[]{"topEncounter", "middleEncounter", "bottomEncounter"}) {
            all.append(text(page, id).getText()).append(' ');
        }
        int rows = 0;
        for (String token : Fx.tokens(all.toString())) {
            String other = Fx.swapTerm(token, termsMap);
            if (other == null) {
                continue;
            }
            SpannableStringBuilder s = new SpannableStringBuilder("[" + token + "]");
            s.setSpan(new StyleSpan(Typeface.BOLD), 0, s.length(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            s.append("  —  [").append(other).append(']');
            TextView row = Ui.text(a, "", 12f, PANEL_INK);
            row.setText(s);
            row.setLineSpacing(0f, 1.45f);
            g.addView(row, gap(6));
            rows++;
        }
        g.setVisibility(glossOpen && rows > 0 ? View.VISIBLE : View.GONE);
        ((ViewGroup.MarginLayoutParams) g.getLayoutParams()).bottomMargin =
                g.getVisibility() == View.VISIBLE ? dp(18) : 0;
        return rows;
    }

    private void toggleGlossary() {
        glossOpen = !glossOpen;
        bookIcon.setColorFilter(glossOpen ? Ui.ACCENT : Ui.TEXT, PorterDuff.Mode.SRC_IN);
        fillGlossary();
    }

    // ---- actions and motion -------------------------------------------------------------------

    private void menu(String menuName, String itemName) {
        Menu m = new PopupMenu(a, pager).getMenu();
        a.getMenuInflater().inflate(Ui.resId(a, "menu", menuName), m);
        a.onOptionsItemSelected(m.findItem(Ui.resId(a, "id", itemName)));
    }

    /** Shake, then reshuffle and relaunch the same deck with no transition, so the flip covers it. */
    private void shuffle() {
        if (reduced) {
            reshuffle();
            return;
        }
        android.animation.ObjectAnimator.ofFloat(pager, "translationX",
                0f, -dp(8), dp(8), -dp(5), dp(5), 0f).setDuration(450).start();
        pager.postDelayed(new Runnable() {
            @Override
            public void run() {
                reshuffle();
            }
        }, 420);
    }

    private void reshuffle() {
        menu("menu_card_actions", "action_shuffle_deck");        // shuffles, then finishes
        Intent again = new Intent(a.getIntent());
        again.addFlags(Intent.FLAG_ACTIVITY_NO_ANIMATION);
        a.startActivity(again);
        a.overridePendingTransition(0, 0);
    }

    private void discardCard() {
        if (reduced) {
            menu("menu_card_actions", "action_discard_card");
            return;
        }
        // flipIn() may still be hinged on the spine, and cancelling it here skips its end
        // action, so take the centre back where the scale and rotation need it.
        pager.setPivotX(pager.getWidth() / 2f);
        pager.animate().translationY(dp(420)).scaleX(0.35f).scaleY(0.35f).rotation(-8f).alpha(0f)
                .setDuration(380).setInterpolator(new AccelerateInterpolator())
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        menu("menu_card_actions", "action_discard_card");
                    }
                }).start();
    }

    /** The page swings back out around the spine, then the screen leaves. */
    private void back() {
        if (reduced) {
            a.finish();
            return;
        }
        spine();
        pager.animate().rotationY(90f).setDuration(180)
                .setInterpolator(new AccelerateInterpolator()).withLayer()
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        a.finish();
                        a.overridePendingTransition(0, 0);
                    }
                }).start();
    }

    /** The card's face swings in around its left edge, the way a book page turns. */
    private void flipIn() {
        if (reduced) {
            return;
        }
        spine();
        pager.setRotationY(90f);
        pager.setAlpha(0.6f);
        pager.animate().rotationY(0f).alpha(1f).setDuration(220)
                .setInterpolator(enter()).withLayer().start();
    }

    /** Hinge the pager on its left edge, the way a page is bound at the spine. */
    private void spine() {
        // Both callers run after layout -- flipIn() from post()-ed ready(), back() from a tap.
        pager.setPivotX(0);
        pager.setCameraDistance(900 * a.getResources().getDisplayMetrics().density);
    }

    private PathInterpolator enter() {
        return new PathInterpolator(.2f, .8f, .2f, 1f);
    }

    /**
     * The deck's back at the foot of the page, faded in from the top so it never sits under text.
     * The design's mask, drawn as a {@code DST_IN} gradient over the image's own layer.
     */
    private ImageView footArt() {
        Ui.CoverImageView v = new Ui.CoverImageView(a, d.footFocus) {
            private final Paint mask = new Paint();

            {
                mask.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
            }

            @Override
            protected void onDraw(Canvas canvas) {
                int w = getWidth(), h = getHeight();
                if (w == 0 || h == 0) {
                    return;
                }
                int save = canvas.saveLayer(0, 0, w, h, null);
                super.onDraw(canvas);
                mask.setShader(new LinearGradient(0, 0, 0, h,
                        new int[]{0x00000000, 0xb3000000, 0xff000000}, new float[]{0f, .55f, 1f},
                        Shader.TileMode.CLAMP));
                canvas.drawRect(0, 0, w, h, mask);
                canvas.restoreToCount(save);
            }
        };
        if (d.footContain) {
            v.setScaleType(ImageView.ScaleType.FIT_CENTER);   // a back that carries printed text
        }
        v.setImageDrawable(art(d.art));
        v.setImageAlpha(Math.round(255 * d.footAlpha));
        ColorMatrix sepia = new ColorMatrix();
        sepia.setSaturation(0.6f);
        v.setColorFilter(new ColorMatrixColorFilter(sepia));
        return v;
    }
}
