package io.github.javormin.eldritchcompanion.GUI.fx;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Android-free helpers for the redesign layer.
 *
 * <p>Its {@code main()} is a JVM self-check: build/fx_compile.ps1 runs it with assertions on and
 * fails the build on an AssertionError. Keep this class free of android imports so it can.
 */
public final class Fx {

    public static final String TAG = "eldritch.fx";

    private Fx() {
    }

    /**
     * Resource-name form of an Ancient One key: {@code "Shudde M'ell" -> "shudde_m_ell"}. The key
     * stays the app's identifier; this only names its art and display-name resources, and must
     * agree with the same function in build/redesign/art_stage.py.
     */
    public static String slug(String name) {
        StringBuilder b = new StringBuilder(name.length());
        for (int i = 0; i < name.length(); i++) {
            char c = Character.toLowerCase(name.charAt(i));
            if ((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9')) {
                b.append(c);
            } else if (b.length() > 0 && b.charAt(b.length() - 1) != '_') {
                b.append('_');
            }
        }
        int n = b.length();
        while (n > 0 && b.charAt(n - 1) == '_') {
            n--;
        }
        return b.substring(0, n);
    }

    /**
     * A deck button's station list re-joined with the design's separator. The three station names
     * are already localized on the button; only the dash between them differs (EN a hyphen, RU and
     * BG an em dash). Non-ASCII is written as escapes, as everywhere else in this pipeline.
     */
    public static String stations(String buttonText) {
        return buttonText.replace(" \u2014 ", " \u00b7 ").replace(" - ", " \u00b7 ");
    }

    /**
     * The deck table's rows: the row each tile lands in, in order, a row closing when the next
     * tile's span would overflow it. Two columns on a phone, three or four on a tablet.
     */
    public static int[] rows(int[] spans, int cols) {
        int[] out = new int[spans.length];
        int row = 0, used = 0;
        for (int i = 0; i < spans.length; i++) {
            if (used > 0 && used + spans[i] > cols) {
                row++;
                used = 0;
            }
            out[i] = row;
            used += spans[i];
        }
        return out;
    }

    // ---- card screen --------------------------------------------------------------------------

    /**
     * The three station map tokens of a region deck, in the order the card XML lists its headers -
     * which is not the order the deck button lists them in. Keyed by deck rather than by station
     * name because the station names are localized and the art file names are not.
     *
     * <p>Antarctica Research prints pairs ("Miskatonic Outpost or Lake Camp"); it takes the token
     * of the first of each pair.
     */
    private static final String[][] MAPS = {
            {"AMERICAS", "arkham", "san_francisco", "buenos_aires"},
            {"EUROPE", "london", "rome", "istanbul"},
            {"ASIA", "shanghai", "tokyo", "sydney"},
            {"GENERAL", "city", "wilderness", "sea"},
            {"RESEARCH", "city", "wilderness", "sea"},
            {"ANTARCTICA-WEST", "snowy_mountains", "city_of_the_elder_things", "plateau_of_leng"},
            {"ANTARCTICA-EAST", "miskatonic_outpost", "lake_camp", "frozen_waste"},
            {"ANTARCTICA-RESEARCH", "miskatonic_outpost", "frozen_waste",
                    "city_of_the_elder_things"},
            {"AFRICA", "the_sahara_desert", "tel_el_amarna", "the_nile_river"},
            {"EGYPT", "alexandria", "the_bent_pyramid", "cairo"},
            {"DREAMLANDS", "celephais", "ulthar", "dylath_leen"},
    };

    /** {@code rd_map_} suffix for a deck's station, or null for a deck that has no stations. */
    public static String mapKey(String deck, int slot) {
        for (String[] row : MAPS) {
            if (row[0].equals(deck)) {
                return row[slot + 1];
            }
        }
        return null;
    }


    /** Cards left beneath the page on screen: the header's "\u00b7 n left". */
    public static int left(int count, int index) {
        return Math.max(0, count - 1 - index);
    }

    /** The bracket tokens printed on a card, in order, without repeats. */
    public static List<String> tokens(String text) {
        List<String> out = new ArrayList<String>();
        if (text == null) {
            return out;
        }
        int at = 0;
        while (true) {
            int open = text.indexOf('[', at);
            if (open < 0) {
                break;
            }
            int close = text.indexOf(']', open);
            if (close < 0) {
                break;
            }
            String token = text.substring(open + 1, close).trim();
            if (token.length() > 0 && !out.contains(token)) {
                out.add(token);
            }
            at = close + 1;
        }
        return out;
    }

    /**
     * The same token with its skill word swapped to the other language, or null when the token
     * carries no skill word. {@code map} is the rd_terms_map string: {@code EN=NATIVE|...}, empty
     * in English. The swap goes both ways, so it reads the card whichever terms mode wrote it.
     */
    public static String swapTerm(String token, String map) {
        if (token == null || map == null || map.isEmpty()) {
            return null;
        }
        for (String pair : map.split("\\|")) {
            int eq = pair.indexOf('=');
            if (eq < 0) {
                continue;
            }
            String en = pair.substring(0, eq), native_ = pair.substring(eq + 1);
            if (token.startsWith(en)) {
                return native_ + token.substring(en.length());
            }
            if (token.startsWith(native_)) {
                return en + token.substring(native_.length());
            }
        }
        return null;
    }

    // ---- expedition deck ----------------------------------------------------------------------

    /**
     * The {@code rd_map_} suffix for an expedition location, out of the rd_exp_maps table
     * ({@code Name=key|Name=key}). The locations are card headers, so they arrive in the app's
     * current language and only a per-language table can name their art.
     */
    public static String expMap(String location, String table) {
        if (location == null || table == null) {
            return null;
        }
        for (String pair : table.split("\\|")) {
            int eq = pair.indexOf('=');
            if (eq > 0 && location.equals(pair.substring(0, eq))) {
                return pair.substring(eq + 1);
            }
        }
        return null;
    }

    // ---- glyph reveal -------------------------------------------------------------------------

    /** The design's arcane alphabet, from the prototype's {@code GL}. */
    static final String GLYPHS = "\u0394\u0398\u039b\u039e\u03a0\u03a3\u03a6\u03a8\u03a9\u2020"
            + "\u2021\u2727\u2609\u263d\u26b9\u2234\u2235\u00a7\u00b6\u16df\u16a6\u16c9";

    /** One frame of a reveal: the text to show and the ranges of it that are lead glyphs. */
    public static final class Frame {
        public final String text;
        /** start,end pairs, in the accent colour at 80%. */
        public final int[] bands;

        Frame(String text, int[] bands) {
            this.text = text;
            this.bands = bands;
        }
    }

    /**
     * The prototype's {@code morphStr}: the string resolves outward from a centre derived from
     * its own characters, a six-character band of glyphs leading the edge and the old string's
     * characters filling the tail. {@code p} runs 0 to 1 over the reveal's frames.
     *
     * <p>{@code keepSame} leaves a string that did not change alone - that is the terms toggle,
     * which only re-renders what it altered; a language switch cycles everything.
     */
    public static Frame morph(String from, String to, float p, boolean keepSame, Random rnd) {
        String a = from == null ? "" : from;
        int n = to == null ? 0 : to.length();
        if (n == 0) {
            return new Frame(to == null ? "" : to, new int[0]);
        }
        boolean same = a.equals(to);
        if (same && keepSame) {
            return new Frame(to, new int[0]);
        }
        long x = 7;
        for (int i = 0; i < n; i++) {
            x = (x * 31 + to.charAt(i)) & 0xffffffffL;
        }
        int c = (int) (x % n);
        float reach = Math.max(c, n - c) + 6;
        float r = p * reach;

        StringBuilder out = new StringBuilder(n);
        List<Integer> bands = new ArrayList<Integer>();
        int bandStart = -1;
        for (int i = 0; i < n; i++) {
            char ch = to.charAt(i);
            int d = Math.abs(i - c);
            boolean glyph;
            if (d < r || ch == ' ' || !Character.isLetter(ch)) {
                out.append(ch);
                glyph = false;
            } else if (d < r + 6) {
                out.append(glyph(rnd));
                glyph = true;
            } else {
                char old = i < a.length() ? a.charAt(i) : 0;
                out.append(!same && old != 0 && old != ' ' ? old : glyph(rnd));
                glyph = true;
            }
            if (glyph && bandStart < 0) {
                bandStart = i;
            } else if (!glyph && bandStart >= 0) {
                bands.add(bandStart);
                bands.add(i);
                bandStart = -1;
            }
        }
        if (bandStart >= 0) {
            bands.add(bandStart);
            bands.add(n);
        }
        int[] flat = new int[bands.size()];
        for (int i = 0; i < flat.length; i++) {
            flat[i] = bands.get(i);
        }
        return new Frame(out.toString(), flat);
    }

    private static char glyph(Random rnd) {
        return GLYPHS.charAt(rnd.nextInt(GLYPHS.length()));
    }

    /**
     * The prototype's star seed: the Lehmer generator from its {@code starsEl()}, so the star
     * field is the one the design was approved with rather than a fresh random one each launch.
     */
    public static final class Rnd {
        private long s;

        public Rnd(long seed) {
            s = seed;
        }

        public double next() {
            s = (s * 16807L) % 2147483647L;
            return s / 2147483647.0;
        }

        public double range(double lo, double hi) {
            return lo + next() * (hi - lo);
        }
    }

    public static void main(String[] args) {
        assert slug("Azathoth").equals("azathoth") : slug("Azathoth");
        assert slug("Yog-Sothoth").equals("yog_sothoth") : slug("Yog-Sothoth");
        assert slug("Shudde M'ell").equals("shudde_m_ell") : slug("Shudde M'ell");
        assert slug("Rise of the Elder Things").equals("rise_of_the_elder_things");
        assert slug("Nephren-Ka").equals("nephren_ka");
        assert slug(" - x - ").equals("x") : slug(" - x - ");

        assert stations("Arkham - San Francisco - Buenos Aires")
                .equals("Arkham \u00b7 San Francisco \u00b7 Buenos Aires");
        assert stations("\u0413\u043e\u0440\u043e\u0434 \u2014 \u041c\u043e\u0440\u0435")
                .equals("\u0413\u043e\u0440\u043e\u0434 \u00b7 \u041c\u043e\u0440\u0435");
        // Titles carry no separator and hyphenated names keep their hyphen.
        assert stations("Dream-Quest").equals("Dream-Quest");

        // Same first draw as the prototype, and the same sequence on a re-seed.
        assert Math.abs(new Rnd(1337).next() - 1337.0 * 16807 / 2147483647) < 1e-15;
        Rnd a = new Rnd(1337), b = new Rnd(1337);
        for (int i = 0; i < 1000; i++) {
            double v = a.next();
            assert v == b.next() && v >= 0 && v < 1 : v;
        }

        // Station maps: the card XML's header order, not the deck button's.
        assert mapKey("AMERICAS", 0).equals("arkham");
        assert mapKey("ANTARCTICA-WEST", 2).equals("plateau_of_leng");
        assert mapKey("GATE", 0) == null;
        assert mapKey("RESEARCH", 1).equals("wilderness");

        // Phone pairs: a lone tile before the Gate's full row keeps its own half-empty row.
        assert java.util.Arrays.equals(rows(new int[]{1, 1, 1, 2, 1, 1}, 2),
                new int[]{0, 0, 1, 2, 3, 3});
        // On its side: four regions a row, then the Gate's two columns beside two tiles.
        assert java.util.Arrays.equals(rows(new int[]{1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1}, 4),
                new int[]{0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 3, 3});
        // Upright tablet: a span that would overflow a row starts the next one.
        assert java.util.Arrays.equals(rows(new int[]{1, 1, 2, 1}, 3), new int[]{0, 0, 1, 1});
        assert rows(new int[0], 4).length == 0;

        assert left(14, 0) == 13 && left(14, 13) == 0 && left(1, 0) == 0;
        assert left(0, 0) == 0 : "an empty deck never reads as -1 left";

        assert tokens("a [LORE + 1] b [WILL] c [LORE + 1]").toString()
                .equals("[LORE + 1, WILL]");
        assert tokens("no brackets").isEmpty() && tokens(null).isEmpty();
        assert tokens("unclosed [LORE").isEmpty();

        String ru = "OBSERVATION=ВНИМАНИЕ|LORE="
                + "ЗНАНИЯ";
        assert swapTerm("LORE - 1", ru).equals("ЗНАНИЯ - 1");
        assert swapTerm("ЗНАНИЯ", ru).equals("LORE");
        assert swapTerm("LOCATION", ru) == null : "an unmapped token gets no glossary row";
        assert swapTerm("LORE", "") == null : "English has no other language to show";

        String maps = "The Amazon=amazon|Tokyo=tokyo|The Heart of Africa=heart_of_africa";
        assert expMap("The Amazon", maps).equals("amazon");
        assert expMap("The Heart of Africa", maps).equals("heart_of_africa");
        assert expMap("Tokyo", maps).equals("tokyo") : "the last entry has no trailing separator";
        assert expMap("The Amazonas", maps) == null : "a location matches whole, not by prefix";
        assert expMap("Tunguska", maps) == null && expMap(null, maps) == null;

        checkMorph();
        System.out.println("Fx: ok");
    }

    private static void checkMorph() {
        Random rnd = new Random(4);
        String from = "Americas", to = "Америка";
        // The last frame is the finished string, with nothing left in the glyph band.
        Frame end = morph(from, to, 1f, false, rnd);
        assert end.text.equals(to) && end.bands.length == 0 : end.text;
        // ... and so is every frame of a string that did not change, when asked to keep it.
        assert morph(to, to, 0f, true, rnd).text.equals(to);
        assert morph(to, to, 0f, false, rnd).bands.length > 0 : "a switch cycles even equal strings";

        for (int f = 0; f <= 19; f++) {
            Frame fr = morph(from, to, f / 19f, false, rnd);
            assert fr.text.length() == to.length() : fr.text;
            for (int i = 0; i + 1 < fr.bands.length; i += 2) {
                assert fr.bands[i] < fr.bands[i + 1] && fr.bands[i + 1] <= to.length();
                assert i == 0 || fr.bands[i] > fr.bands[i - 1] : "bands are disjoint and in order";
            }
        }
        // Spaces and punctuation never scramble, at any point of the reveal.
        String spaced = "a b · c-d";
        for (int f = 0; f <= 12; f++) {
            String out = morph("x y · z-w", spaced, f / 12f, false, rnd).text;
            for (int i = 0; i < spaced.length(); i++) {
                assert Character.isLetter(spaced.charAt(i)) || out.charAt(i) == spaced.charAt(i)
                        : out;
            }
        }
        assert morph("x", "", 0f, false, rnd).text.isEmpty();
    }
}
