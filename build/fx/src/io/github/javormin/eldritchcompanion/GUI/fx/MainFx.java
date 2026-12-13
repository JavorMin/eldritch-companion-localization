package io.github.javormin.eldritchcompanion.GUI.fx;

import android.app.Activity;
import android.graphics.Typeface;
import android.util.Log;
import android.view.Gravity;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

import io.github.javormin.eldritchcompanion.Config;
import io.github.javormin.eldritchcompanion.Decks;

/**
 * The deck table: Ancient One header, a two-column grid of art tiles and the Discard row.
 * A tablet takes three columns, and four on its side, where the header becomes a side panel
 * carrying the Discard row and the language footer.
 *
 * <p>Hooked from GUI.EldritchCompanion.onCreate (shell) and the end of .onResume (grid). Every
 * deck keeps its own Button - id, {@code android:onClick="drawCard"} handler and all - parked in a
 * zero-height holder so the activity's own {@code findViewById} calls still find it; the tile is a
 * skin over it and taps it. The grid is built in onResume because onCreate decides which decks are
 * in play <em>after</em> the attach hook runs, and onResume is where the activity refreshes the
 * Expedition, Mystic Ruins and Dream-Quest labels.
 */
public final class MainFx {

    // Label sources that are not a string resource name.
    private static final String STATIONS = "@stations";      // the button's own station list
    // The button's own text: the Special decks' data-driven labels, and every deck title the
    // RU and BG trees carry inline in the layout rather than as a string resource.
    private static final String BUTTON = "@button";
    private static final String AO = "@ao";                  // Ancient One display name
    private static final String EXPEDITION = "@expedition";
    private static final String MYSTIC = "@mystic";
    private static final String DREAM_QUEST = "@dreamq";

    /**
     * One deck tile. Hue, art, crop and opacity follow the prototype's tile table; the expansion
     * and Special decks reuse the same component with their legacy button colour brightened for
     * the dark ground.
     */
    private static final class T {
        final String id, title, sub, art;
        final int hue;
        int titleColor, height = 108, washAlpha = 0x40;
        float focusY = 0.28f, artAlpha = 0.85f;
        boolean span, token, pencil;

        T(String id, String title, String sub, String art, int hue) {
            this.id = id;
            this.title = title;
            this.sub = sub;
            this.art = art;
            this.hue = hue;
            this.titleColor = hue;
        }

        T h(int v) { height = v; return this; }
        T crop(float v) { focusY = v; return this; }
        T op(float v) { artAlpha = v; return this; }
        T title(int c) { titleColor = c; return this; }
        T wash(int alpha) { washAlpha = alpha; return this; }
        T span() { span = true; return this; }
        T token() { token = true; return this; }
        T pencil() { pencil = true; return this; }
    }

    private static T d(String id, String title, String sub, String art, int hue) {
        return new T(id, title, sub, art, hue);
    }

    /** Grid order: the design's for the base decks, with each expansion deck beside its kin. */
    private static final T[] TILES = {
            d("americasButton", "rd_deck_americas", STATIONS, "americas", 0xff3ddc6a),
            d("europeButton", "rd_deck_europe", STATIONS, "europe", 0xffffa447),
            d("asiaButton", "rd_deck_asia", STATIONS, "asia", 0xffc07dff),
            d("antWestButton", "rd_deck_ant_west", STATIONS, "mountain", 0xffd4b3d7),
            d("antEastButton", "rd_deck_ant_east", STATIONS, "outpost", 0xffd4b32e),
            d("africaButton", "rd_deck_africa", STATIONS, "africa", 0xffd99a3a),
            d("egyptButton", "rd_deck_egypt", STATIONS, "egypt", 0xfff0564e),
            d("dreamlandsButton", "rd_deck_dreamlands", STATIONS, "dreamlands", 0xffbcdc4d),
            d("generalButton", "rd_deck_general", STATIONS, "general", 0xff000000)
                    .title(Ui.TEXT).wash(0xb3),
            d("gateButton", BUTTON, "rd_deck_other_world", "gate", 0xff4de3c1)
                    .span().h(88).crop(0.42f).op(0.9f).token(),
            d("expeditionButton", EXPEDITION, "rd_deck_expedition", "expedition", 0xffe3c15a)
                    .crop(0.5f).op(0.75f).pencil(),
            d("researchButton", BUTTON, AO, "research", 0xffe9e9ed).crop(0.3f),
            d("antResearchButton", BUTTON, null, "ant_research", 0xffe08a4a).crop(0.3f),
            d("mysticRuinsButton", "rd_deck_mystic", MYSTIC, "mystic_ruins", 0xff4f8dff).crop(0.18f),
            d("dreamQuestButton", "rd_deck_dreamq", DREAM_QUEST, "dream_quest", 0xfff07ad0)
                    .crop(0.5f).op(0.8f),
            d("special1Button", BUTTON, null, "general", 0xff7fd0c6).h(76),
            d("special2Button", BUTTON, null, "general", 0xff4fd18d).h(76),
            d("special3Button", BUTTON, null, "general", 0xff35c47f).h(76),
            d("disasterButton", BUTTON, null, "disaster", 0xffb3121b)
                    .title(0xffe0282f).h(76).crop(0.4f).op(0.8f),
            d("devastationButton", BUTTON, null, "devastation", 0xffc97a4a)
                    .title(0xffe8a877).h(76).crop(0.35f).op(0.8f),
    };

    private static final int HEADER_DP = 132;
    private static final int RADIUS_DP = 10;
    private static final int GAP_DP = 8;
    // Tablets: a taller header band in portrait, a side panel in landscape, taller tiles.
    private static final int TABLET_HEADER_DP = 240;
    private static final int RAIL_DP = 340;
    private static final float TABLET_TILE_SCALE = 1.5f;

    /** The instance the resume hook talks to; there is only ever one Main on screen. A weak
     * reference so an ended game does not pin its activity and every tile bitmap in it. */
    private static java.lang.ref.WeakReference<MainFx> current;

    private final Activity a;
    private final boolean reduced;
    /** Tablet; tablet on its side (Ancient One in a side panel); tiles per grid row. */
    private final boolean tablet, rail;
    private final int cols;
    private final List<View> tiles = new ArrayList<View>();
    private final List<T> shown = new ArrayList<T>();

    private LinearLayout grid;
    /** The side panel's bottom column: Ancient One name, Discard row, language footer. */
    private LinearLayout railCol;
    private View discardRow;
    private TextView discardCount;
    private int lastDiscard = -1;

    public static void attach(Activity a) {
        Log.i(Fx.TAG, "MainFx.attach");
        Ui.orient(a);
        MainFx fx = new MainFx(a);
        current = new java.lang.ref.WeakReference<MainFx>(fx);
        fx.build();
        if (Ui.irisPending) {
            Ui.irisPending = false;
            IrisView.open((ViewGroup) a.findViewById(android.R.id.content));
        }
    }

    /** End of onResume: the activity has just rewritten its deck labels. */
    public static void resume(Activity a) {
        MainFx fx = current == null ? null : current.get();
        if (fx != null && fx.a == a) {
            fx.refresh();
        }
    }

    private MainFx(Activity a) {
        this.a = a;
        this.reduced = Ui.reducedMotion(a);
        this.tablet = Ui.tablet(a);
        this.rail = Ui.landscape(a);
        this.cols = rail ? 4 : tablet ? 3 : 2;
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
            a.getActionBar().hide();     // the header carries the title and End game now
        }
        final ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
        ScrollView scroll = (ScrollView) find("mainScrollView");
        LinearLayout col = (LinearLayout) scroll.getChildAt(0);
        View langEn = find("zLangEn");
        ViewGroup footer = langEn == null ? null : (ViewGroup) langEn.getParent();

        // The buttons stay in the tree - the activity gates their visibility and rewrites their
        // text by id - but out of the layout: each tile reads and taps its own button.
        LinearLayout holder = new LinearLayout(a);
        holder.setVisibility(View.INVISIBLE);
        for (int i = col.getChildCount() - 1; i >= 0; i--) {
            View child = col.getChildAt(i);
            col.removeViewAt(i);
            holder.addView(child, 0, Ui.lp(0, 0));
        }

        grid = new LinearLayout(a);
        grid.setOrientation(LinearLayout.VERTICAL);
        grid.setClipChildren(false);
        col.setClipChildren(false);
        col.addView(grid, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        col.addView(holder, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0));

        scroll.setClipChildren(false);
        if (rail) {
            scroll.setPadding(dp(8), dp(24), dp(28), dp(24));
        } else if (tablet) {
            scroll.setPadding(dp(24), dp(14), dp(24), dp(16));
        } else {
            scroll.setPadding(dp(16), dp(6), dp(16), dp(12));
        }
        scroll.setClipToPadding(false);

        Ui.detach(scroll);
        if (footer != null) {
            Ui.detach(footer);
        }
        content.removeAllViews();
        LinearLayout outer = new LinearLayout(a);
        outer.setOrientation(rail ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        content.addView(outer, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        if (rail) {
            outer.addView(header(), Ui.lp(dp(RAIL_DP), ViewGroup.LayoutParams.MATCH_PARENT));
            outer.addView(scroll, Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        } else {
            outer.addView(header(), Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(tablet ? TABLET_HEADER_DP : HEADER_DP)));
            outer.addView(scroll, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        }
        if (footer != null) {
            LinearLayout.LayoutParams flp = Ui.lp(
                    tablet && !rail ? dp(360) : ViewGroup.LayoutParams.MATCH_PARENT,
                    dp(tablet ? 40 : 34));
            if (rail) {
                flp.topMargin = dp(12);
                railCol.addView(footer, flp);
            } else {
                flp.gravity = Gravity.CENTER_HORIZONTAL;
                flp.leftMargin = dp(16);
                flp.rightMargin = dp(16);
                flp.bottomMargin = dp(14);
                flp.topMargin = dp(8);
                outer.addView(footer, flp);
            }
            // onCreate styles the footer after this hook; style it back on the next pass.
            final ViewGroup seg = footer;
            content.post(new Runnable() {
                @Override
                public void run() {
                    Ui.segmented(seg);
                    Reveal.arm(seg, content);
                }
            });
        }
    }

    private FrameLayout header() {
        FrameLayout h = new FrameLayout(a);
        Ui.CoverImageView art = new Ui.CoverImageView(a, 0.30f);
        art.setImageDrawable(Ui.drawable(a, "rd_ao_" + Fx.slug(Config.ANCIENT_ONE)));
        art.setAlpha(0.6f);
        Ui.lighten(art);
        h.addView(art, cover());
        h.addView(SkyView.band(a), cover());

        View grad = new View(a);
        grad.setBackground(Ui.vGradient(new int[]{0x0d161826, 0x99161826, 0xff161826},
                rail ? new float[]{0f, 0.5f, 0.8f} : new float[]{0f, 0.6f, 1f}));
        h.addView(grad, cover());

        LinearLayout names = new LinearLayout(a);
        names.setOrientation(LinearLayout.VERTICAL);
        names.addView(Ui.kicker(a, Ui.str(a, "rd_hdr_ancient_one"), Ui.ACCENT),
                Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        TextView name = Ui.text(a, Ui.str(a, "rd_ao_" + Fx.slug(Config.ANCIENT_ONE)),
                rail ? 44f : tablet ? 40f : 30f, Ui.TEXT);
        name.setTypeface(Ui.caslon(a));
        LinearLayout.LayoutParams nlp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.topMargin = dp(2);
        names.addView(name, nlp);

        if (rail) {
            // The header band turned on its side: art down the left, fading into the grid.
            View fade = new View(a);
            fade.setBackground(Ui.hFade());
            h.addView(fade, cover());

            TextView end = endGameButton();
            end.setBackground(Ui.rect(0x99161826, Ui.BORDER, dp(1), dp(8)));
            end.setPadding(dp(14), 0, dp(14), 0);
            FrameLayout.LayoutParams elp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, dp(40), Gravity.TOP | Gravity.START);
            elp.leftMargin = dp(28);
            elp.topMargin = dp(22);
            h.addView(end, elp);

            railCol = new LinearLayout(a);
            railCol.setOrientation(LinearLayout.VERTICAL);
            railCol.addView(names, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM);
            clp.leftMargin = dp(28);
            clp.rightMargin = dp(24);
            clp.bottomMargin = dp(24);
            h.addView(railCol, clp);
            return h;
        }

        LinearLayout bar = new LinearLayout(a);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.BOTTOM);
        bar.addView(names, Ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        bar.addView(endGameButton(), Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                dp(tablet ? 44 : 32)));

        FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM);
        blp.leftMargin = dp(tablet ? 24 : 16);
        blp.rightMargin = dp(tablet ? 24 : 16);
        blp.bottomMargin = dp(tablet ? 16 : 10);
        h.addView(bar, blp);
        return h;
    }

    private TextView endGameButton() {
        TextView b = Ui.text(a, Ui.str(a, "main_menu_end_game"), tablet ? 14f : 12f, Ui.TEXT);
        b.setGravity(Gravity.CENTER);
        b.setPadding(dp(10), 0, dp(10), 0);
        Ui.tap(b, dp(8), 170, new Runnable() {
            @Override
            public void run() {
                EndView.show(a, new Runnable() {
                    @Override
                    public void run() {
                        endGame();
                    }
                });
            }
        });
        return b;
    }

    /**
     * The activity's own End game action. Inflating the real menu into a PopupMenu's Menu is the
     * only way to hand onOptionsItemSelected a genuine MenuItem without writing a stub for the
     * interface - and it keeps the deletion of discard.xml where the app already does it.
     */
    private void endGame() {
        Menu menu = new PopupMenu(a, grid).getMenu();
        a.getMenuInflater().inflate(Ui.resId(a, "menu", "menu_eldritch_companion"), menu);
        a.onOptionsItemSelected(menu.findItem(Ui.resId(a, "id", "action_end_game")));
    }

    private static FrameLayout.LayoutParams cover() {
        return new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
    }

    // ---- grid ---------------------------------------------------------------------------------

    private void refresh() {
        boolean first = grid.getChildCount() == 0;
        if (first) {
            buildGrid();
        } else {
            for (int i = 0; i < tiles.size(); i++) {
                dress(tiles.get(i), shown.get(i));
            }
        }
        discard();
        if (first) {
            dealIn();       // after discard(), so a dimmed empty pile deals in dimmed
            // The deck labels are written in onResume, so this is the first frame that holds
            // the new language; a switch on the table replays over it.
            Reveal.replay(a.findViewById(android.R.id.content));
        }
    }

    private void buildGrid() {
        for (T t : TILES) {
            Button b = (Button) find(t.id);
            if (b != null && b.getVisibility() == View.VISIBLE) {
                tiles.add(tile(t, b));
                shown.add(t);
            }
        }
        // A span tile takes two columns: the whole row on a phone, half of it on its side.
        int[] spans = new int[shown.size()];
        for (int i = 0; i < spans.length; i++) {
            spans[i] = Math.min(shown.get(i).span ? 2 : 1, cols);
        }
        int[] rowOf = Fx.rows(spans, cols);
        List<View> pending = new ArrayList<View>();
        List<Integer> pendingSpans = new ArrayList<Integer>();
        int pendingHeight = 0;
        for (int i = 0; i < spans.length; i++) {
            if (i > 0 && rowOf[i] != rowOf[i - 1]) {
                flush(pending, pendingSpans, pendingHeight);
                pendingHeight = 0;
            }
            pending.add(tiles.get(i));
            pendingSpans.add(spans[i]);
            pendingHeight = Math.max(pendingHeight,
                    dp(shown.get(i).height * (tablet ? TABLET_TILE_SCALE : 1f)));
        }
        flush(pending, pendingSpans, pendingHeight);
        View discard = discardRow();
        if (rail) {
            LinearLayout.LayoutParams lp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(48));
            lp.topMargin = dp(24);
            railCol.addView(discard, 1, lp);        // under the name, over the footer
        } else {
            grid.addView(discard, rowParams(dp(tablet ? 52 : 44)));
        }
    }

    /**
     * Lay out what is waiting, columns kept true across rows: each tile sits in a cell padded by
     * half the gap and the row hangs half a gap past the grid, so a span tile is exactly two
     * columns and their gap. (Margins would not do: LinearLayout takes them off before sharing
     * out the weights, so the columns would drift with the tile count.) A short row keeps its
     * tiles at column width.
     */
    private void flush(List<View> pending, List<Integer> spans, int height) {
        if (pending.isEmpty()) {
            return;
        }
        LinearLayout row = row(height);
        int used = 0;
        for (int i = 0; i < pending.size(); i++) {
            FrameLayout cell = new FrameLayout(a);
            cell.setClipChildren(false);
            cell.setClipToPadding(false);
            cell.setPadding(dp(GAP_DP) / 2, 0, dp(GAP_DP) / 2, 0);
            cell.addView(pending.get(i), cover());
            row.addView(cell, Ui.lp(0, ViewGroup.LayoutParams.MATCH_PARENT, spans.get(i)));
            used += spans.get(i);
        }
        if (used < cols) {
            row.addView(new View(a), Ui.lp(0, 1, cols - used));
        }
        pending.clear();
        spans.clear();
    }

    private LinearLayout row(int height) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setClipChildren(false);
        LinearLayout.LayoutParams lp = rowParams(height);
        lp.leftMargin = -dp(GAP_DP) / 2;
        lp.rightMargin = -dp(GAP_DP) / 2;
        grid.addView(row, lp);
        return row;
    }

    private LinearLayout.LayoutParams rowParams(int height) {
        LinearLayout.LayoutParams lp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT, height);
        if (grid.getChildCount() > 0) {
            lp.topMargin = dp(GAP_DP);
        }
        return lp;
    }

    /** opacity 0 / +18 dp / scale .96 -> normal, 380 ms, 45 ms per tile in grid order. */
    private void dealIn() {
        if (reduced) {
            return;
        }
        List<View> all = new ArrayList<View>(tiles);
        all.add(discardRow);
        for (int i = 0; i < all.size(); i++) {
            View v = all.get(i);
            float target = v.getAlpha();          // a dimmed empty deck deals in dimmed
            v.setAlpha(0f);
            v.setTranslationY(dp(18));
            v.setScaleX(0.96f);
            v.setScaleY(0.96f);
            v.animate().alpha(target).translationY(0f).scaleX(1f).scaleY(1f)
                    .setStartDelay(i * 45).setDuration(380)
                    .setInterpolator(new android.view.animation.PathInterpolator(.2f, .8f, .2f, 1f))
                    .start();
        }
    }

    // ---- one tile -----------------------------------------------------------------------------

    private View tile(T t, final Button b) {
        float r = dp(RADIUS_DP);
        FrameLayout f = new FrameLayout(a);
        f.setBackground(Ui.rect(0xff232532, 0, 0, Math.round(r)));
        // Clip the card, not just its art: the 4 dp edge is too narrow to carry a 10 dp radius of
        // its own and would otherwise show square corners outside the tile. The pulse ring is
        // added to the window's content view, so clipping here does not cut it off.
        Ui.round(f, r);

        if (t.art != null) {
            Ui.CoverImageView art = new Ui.CoverImageView(a, t.focusY);
            art.setImageDrawable(Ui.drawable(a, "rd_deck_" + t.art));
            art.setAlpha(t.artAlpha);
            art.setScaleX(1.02f);
            art.setScaleY(1.02f);
            f.addView(art, cover());
        }

        View grad = new View(a);
        grad.setBackground(Ui.vGradient(new int[]{0x0d161826, 0x8c161826, 0xf5161826},
                new float[]{0f, 0.45f, 1f}, r));
        f.addView(grad, cover());

        View wash = new View(a);
        int washTop = t.hue & 0x00ffffff;
        int washBottom = washTop | (t.washAlpha << 24);
        wash.setBackground(Ui.vGradient(new int[]{washTop, washBottom},
                new float[]{0.45f, 1f}, r));
        f.addView(wash, cover());

        View edge = new View(a);
        edge.setBackground(Ui.leftEdge(t.hue, r));
        f.addView(edge, new FrameLayout.LayoutParams(dp(4), ViewGroup.LayoutParams.MATCH_PARENT));

        View border = new View(a);
        border.setBackground(Ui.rect(0, 0x0fe9e9ed, dp(1), Math.round(r)));
        f.addView(border, cover());

        LinearLayout caption = new LinearLayout(a);
        caption.setOrientation(LinearLayout.VERTICAL);
        TextView title = Ui.text(a, "", tablet ? 17f : 15f, t.titleColor);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTag("title");
        caption.addView(title, Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        if (t.sub != null) {
            TextView sub = Ui.text(a, "", tablet ? 12.5f : 11f, Ui.TEXT2);
            sub.setTag("sub");
            if (tablet) {
                sub.setLineSpacing(0f, 1.1f);
            }
            LinearLayout.LayoutParams slp = Ui.lp(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(tablet ? 3 : 2);
            caption.addView(sub, slp);
        }
        int token = dp(tablet ? 80 : 60);
        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM);
        clp.leftMargin = dp(tablet ? 16 : 12);
        // Clear of the pencil, and of the Gate token on a tablet, where the tile is narrower.
        clp.rightMargin = t.pencil ? dp(tablet ? 60 : 52)
                : t.token && tablet ? token + dp(28) : dp(10);
        clp.bottomMargin = dp(tablet ? 14 : 10);
        f.addView(caption, clp);

        if (t.token) {
            ImageView art = new ImageView(a);
            art.setImageDrawable(Ui.drawable(a, "rd_token_gate"));
            FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(token, token,
                    Gravity.END | Gravity.CENTER_VERTICAL);
            tlp.rightMargin = dp(tablet ? 20 : 14);
            f.addView(art, tlp);
        }
        if (t.pencil) {
            f.addView(pencil(), pencilParams());
        }

        TextView tag = Ui.kicker(a, Ui.str(a, "rd_tag_empty"), Ui.TEXT2);
        tag.setBackground(Ui.rect(0x99161826, Ui.BORDER, dp(1), dp(999)));
        tag.setPadding(dp(6), dp(3), dp(6), dp(3));
        tag.setTag("tag");
        tag.setVisibility(View.GONE);
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.START);
        glp.leftMargin = dp(12);
        glp.topMargin = dp(10);
        f.addView(tag, glp);

        Ui.tap(f, r, 170, new Runnable() {
            @Override
            public void run() {
                b.performClick();
            }
        });
        dress(f, t);
        return f;
    }

    private View pencil() {
        FrameLayout p = new FrameLayout(a);
        p.setBackground(Ui.oval(0xb8161826, 0x38e9e9ed, dp(1)));
        ImageView icon = new ImageView(a);
        icon.setImageDrawable(Ui.drawable(a, "rd_ic_pencil"));
        p.addView(icon, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        final Button remove = (Button) find("removeButton");
        if (remove != null) {
            p.setContentDescription(remove.getText());
            Ui.tap(p, dp(20), 170, new Runnable() {
                @Override
                public void run() {
                    remove.performClick();
                }
            });
        }
        return p;
    }

    private FrameLayout.LayoutParams pencilParams() {
        int size = dp(tablet ? 44 : 40), inset = dp(tablet ? 10 : 8);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size,
                Gravity.TOP | Gravity.END);
        lp.topMargin = inset;
        lp.rightMargin = inset;
        return lp;
    }

    /** Re-read the labels the activity may have rewritten, and the empty state. */
    private void dress(View tile, T t) {
        Button b = (Button) find(t.id);
        setText(tile, "title", label(t.title, b));
        setText(tile, "sub", label(t.sub, b));

        boolean empty = EXPEDITION.equals(t.title) && expeditionEmpty();
        tile.setAlpha(empty ? 0.45f : 1f);
        tile.findViewWithTag("tag").setVisibility(empty ? View.VISIBLE : View.GONE);
    }

    /**
     * Whether the Expedition deck has run out, by the marker its location getter returns: the
     * label_empty string in the merged app, which localizes it, and the literal "EMPTY" the
     * single-language apps still hardcode - reading Config.EMPTY_LABEL would be a
     * NoSuchFieldError there, since that field is one of the merged app's own additions.
     */
    private boolean expeditionEmpty() {
        String at = Decks.CARDS.getExpeditionLocation();
        int id = Ui.resId(a, "string", "label_empty");
        return "EMPTY".equals(at) || (id != 0 && a.getString(id).equals(at));
    }

    private void setText(View tile, String tag, CharSequence value) {
        TextView v = (TextView) tile.findViewWithTag(tag);
        if (v != null && value != null) {
            v.setText(value);
        }
    }

    private CharSequence label(String source, Button b) {
        if (source == null) {
            return null;
        }
        if (source.charAt(0) != '@') {
            return Ui.str(a, source);
        }
        if (STATIONS.equals(source)) {
            // The button already carries the localized station list, joined with its own dash.
            return Fx.stations(String.valueOf(b.getText()));
        }
        if (BUTTON.equals(source)) {
            return b.getText();
        }
        if (AO.equals(source)) {
            return Ui.str(a, "rd_ao_" + Fx.slug(Config.ANCIENT_ONE));
        }
        if (EXPEDITION.equals(source)) {
            return Decks.CARDS.getExpeditionLocation();
        }
        if (MYSTIC.equals(source)) {
            return Decks.CARDS.getMysticRuinsLocation();
        }
        return Decks.CARDS.getDreamQuestLocation();
    }

    // ---- discard ------------------------------------------------------------------------------

    private View discardRow() {
        final Button b = (Button) find("discardButton");
        LinearLayout row = Ui.row(a);
        row.setGravity(Gravity.CENTER);
        row.setClipChildren(false);
        android.graphics.drawable.GradientDrawable dash = Ui.rect(0, Ui.BORDER, 0, dp(RADIUS_DP));
        dash.setStroke(dp(1), Ui.BORDER, dp(5), dp(4));
        row.setBackground(dash);

        ImageView trash = new ImageView(a);
        trash.setImageDrawable(Ui.drawable(a, "rd_ic_trash"));
        row.addView(trash, Ui.lp(dp(16), dp(16)));

        TextView label = Ui.text(a, b.getText() + "  \u00b7", 13f, Ui.MUTED);
        LinearLayout.LayoutParams llp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        llp.leftMargin = dp(8);
        row.addView(label, llp);

        discardCount = Ui.text(a, "0", 13f, Ui.MUTED);
        LinearLayout.LayoutParams clp = Ui.lp(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.leftMargin = dp(5);
        row.addView(discardCount, clp);

        Ui.tap(row, dp(RADIUS_DP), 170, new Runnable() {
            @Override
            public void run() {
                b.performClick();
            }
        });
        discardRow = row;
        return row;
    }

    /**
     * getDeck() reshuffles a deck it finds empty, so it is only safe on DISCARD - which refills
     * from itself and so stays empty. It is also what the activity's own drawCard asks.
     */
    private void discard() {
        int n = Decks.CARDS.getDeck("DISCARD").size();
        discardCount.setText(String.valueOf(n));
        discardRow.setAlpha(n == 0 ? 0.45f : 1f);
        boolean landed = lastDiscard >= 0 && n > lastDiscard;
        lastDiscard = n;
        if (landed && !reduced) {
            discardCount.setTextColor(Ui.ACCENT_LIGHT);
            discardCount.setScaleX(1.5f);
            discardCount.setScaleY(1.5f);
            discardCount.animate().scaleX(1f).scaleY(1f).setDuration(500)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            discardCount.setTextColor(Ui.MUTED);
                        }
                    }).start();
            Ui.ring(discardRow, dp(RADIUS_DP));
        }
    }
}
