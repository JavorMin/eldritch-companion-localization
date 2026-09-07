package reynier.eldritchcompanion.GUI.fx;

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
        System.out.println("Fx: ok");
    }
}
