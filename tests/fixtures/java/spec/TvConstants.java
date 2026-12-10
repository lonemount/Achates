// achates-fixture
// source: jvm-spec
// feature: TvConstants
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-constants, rule:statics

package spec;

// Translation validation (M12-F1): constants (docs/ir-spec.md 2.7, 3.1 `static`). A static final int, which javac and ecj inline; a static final
// long; and an array constant read in a loop, which stays a getstatic of a table that <clinit> builds (the checker evaluates <clinit> when a
// method reads the static, docs/fixture-format.md section 4).
public final class TvConstants {
    static final int K = 1000;
    static final long BIG = 1L << 40;
    static final int[] TABLE = {3, 1, 4, 1, 5, 9, 2, 6};
    static final int[] EMPTY = {};
    static final long[] WIDE = {Long.MIN_VALUE, -1L, 0L, Long.MAX_VALUE};

    static int scale(int x) { return x * K; }
    static long big(long x) { return x + BIG; }
    static int tableSum() {
        int s = 0;
        for (int i = 0; i < TABLE.length; i++) { s += TABLE[i]; }
        return s;
    }
    static int tableAt(int i) { return TABLE[i]; }
    static int tableLen() { return TABLE.length; }
    static int emptyLen() { return EMPTY.length; }
    static int emptyAt(int i) { return EMPTY[i]; }
    static long wideAt(int i) { return WIDE[i & 3]; }
    static int lookup(int x) {
        int best = 0;
        for (int i = 0; i < TABLE.length; i++) {
            if (TABLE[i] <= x && TABLE[i] > best) { best = TABLE[i]; }
        }
        return best;
    }
}
