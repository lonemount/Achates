// Reviewer probe for M6-T2c, round 1 (docs/reviews/M6-T2c.md). No fixture marker: run.sh compiles it with javac and ECJ, lifts every
// method with `achates extract --closure`, checks it, pins each verdict (expected/verdicts.txt) and judges the manifest's externals by
// docs/ownership.md 5.2; --deep runs every accepted model against the JVM. KU2: a call of one of the seven J rows links by E2 unchanged.
// Shapes: each row; a dropped result (pop, pop2); rows nested across widths; argument evaluation (null, index, idiv) before the row's own
// zero check; conditions, loops, a switch; lifted wrappers, recursion and M5 rows beside; constants and an extracted static table;
// instance fields; narrow arguments and results; fresh arrays.
package review2c;

/** Java callers of KU2's seven J rows (helper program for review/M6-T2c, no fixture marker). */
public final class J2c {
    // 1. each row, directly
    public static int di(int a, int b) { return Integer.divideUnsigned(a, b); }
    public static int ri(int a, int b) { return Integer.remainderUnsigned(a, b); }
    public static int ci(int a, int b) { return Integer.compareUnsigned(a, b); }
    public static long wi(int a) { return Integer.toUnsignedLong(a); }
    public static long dl(long a, long b) { return Long.divideUnsigned(a, b); }
    public static long rl(long a, long b) { return Long.remainderUnsigned(a, b); }
    public static int cl(long a, long b) { return Long.compareUnsigned(a, b); }

    // 2. a discarded result (pop, pop2) still throws; a comparison never does
    public static int dropI(int a, int b) { Integer.divideUnsigned(a, b); return 1; }
    public static int dropRI(int a, int b) { Integer.remainderUnsigned(a, b); return 5; }
    public static int dropL(long a, long b) { Long.remainderUnsigned(a, b); return 2; }
    public static int dropDL(long a, long b) { Long.divideUnsigned(a, b); return 6; }
    public static int dropC(long a, long b) { Long.compareUnsigned(a, b); Integer.compareUnsigned((int) a, (int) b); return 3; }
    public static int dropW(int a) { Integer.toUnsignedLong(a); return 4; }

    // 3. nested rows, across widths
    public static int nest(int a, int b, int c) { return Integer.divideUnsigned(Integer.remainderUnsigned(a, b), c); }
    public static long widen(int a, int b) { return Long.divideUnsigned(Integer.toUnsignedLong(a), Integer.toUnsignedLong(b)); }
    public static int cmpWide(int a, long b) { return Long.compareUnsigned(Integer.toUnsignedLong(a), b); }
    public static long mixWide(long a, int pad, long b) { return Long.remainderUnsigned(a, b) + pad; }

    // 4. arguments are evaluated before the row's own zero check; writes before a throw stay
    public static int order1(int[] x, int b) { return Integer.divideUnsigned(x[0], b); }
    public static int order2(int a, int b, int c) { return Integer.divideUnsigned(a / b, c); }
    public static int order3(int[] x, int b) { x[0] = 7; return Integer.remainderUnsigned(x[1], b); }
    public static long order4(long[] x, long b) { x[0] = Long.divideUnsigned(x[0], b); x[1] = 9; return x[1]; }
    public static int order5(int[] x, int[] y) { return Integer.divideUnsigned(x[0], y[0]); }
    public static int order6(int a, int[] y) { y[0] = Integer.remainderUnsigned(a, y[1]); return y[0]; }

    // 5. conditions, loops, switch
    public static int branch(int a, int b) { if (Integer.compareUnsigned(a, b) < 0) return -100; return Integer.divideUnsigned(a, b == 0 ? 1 : b); }
    public static int loop(int a, int d) { int n = 0; while (Integer.compareUnsigned(a, 0) > 0 && n < 40) { a = Integer.divideUnsigned(a, d); n++; } return n; }
    public static long sum(long[] xs, long d) { long s = 0; for (long x : xs) s += Long.remainderUnsigned(x, d); return s; }
    public static int ternary(int a, int b) { return b == 0 ? 0 : Integer.divideUnsigned(a, b); }
    public static int sw(int k, int a, int b) {
        switch (k) {
            case 0: return Integer.divideUnsigned(a, b);
            case 1: return Integer.remainderUnsigned(a, b);
            case 2: return Integer.compareUnsigned(a, b);
            default: return (int) Integer.toUnsignedLong(a);
        }
    }
    public static int maxIdx(int[] xs) { int m = 0; for (int i = 1; i < xs.length; i++) if (Integer.compareUnsigned(xs[i], xs[m]) > 0) m = i; return m; }

    // 6. lifted wrappers, recursion, M5 rows beside
    static int helper(int a, int b) { return Integer.divideUnsigned(a, b); }
    public static int viaHelper(int a, int b) { return helper(a, b) + 1; }
    static long helperL(long a, long b) { return Long.compareUnsigned(a, b); }
    public static long viaBoth(int a, int b, long c, long d) { return helper(a, b) + helperL(c, d) + Integer.toUnsignedLong(a); }
    public static int mixed(int a, int b) { return Math.max(Integer.remainderUnsigned(a, b), Integer.bitCount(a)); }
    public static int rec(int a, int n) { return n <= 0 ? a : rec(Integer.divideUnsigned(a, 3), n - 1); }
    public static int[] grow(int[] a, int b) { int[] r = java.util.Arrays.copyOf(a, Integer.remainderUnsigned(b, 4)); return r; }

    // 7. constants and statics
    static final int[] T = {0, 3, -1};
    public static int constArgs() { return Integer.divideUnsigned(-1, 2); }
    public static long constWide() { return Long.divideUnsigned(-1L, 3L) + Long.remainderUnsigned(Long.MIN_VALUE, 7L); }
    public static int staticArg(int a) { return Integer.divideUnsigned(a, T[1]); }
    public static int staticZero(int a) { return Integer.remainderUnsigned(a, T[0]); }

    // 8. instance members
    int f;
    long g;
    public int inst(int b) { return Integer.divideUnsigned(f, b); }
    public void setQ(int b) { f = Integer.divideUnsigned(f, b); }
    public void setG(long b) { g = Long.remainderUnsigned(g, b); f = 1; }

    // 9. narrow arguments and results
    public static byte narrowRes(int a, int b) { return (byte) Integer.divideUnsigned(a, b); }
    public static int byteArgs(byte a, short b) { return Integer.divideUnsigned(a, b); }
    public static int charArgs(char a, char b) { return Integer.compareUnsigned(a, b); }
    public static boolean boolRes(long a, long b) { return Long.compareUnsigned(a, b) > 0; }
    public static short shortRes(long a, long b) { return (short) Long.remainderUnsigned(a, b); }

    // 10. fresh arrays filled from rows
    public static int[] fresh(int a, int b) { int[] r = new int[2]; r[0] = Integer.divideUnsigned(a, b); r[1] = Integer.remainderUnsigned(a, b); return r; }
    public static long[] freshL(int a) { return new long[] {Integer.toUnsignedLong(a), Integer.toUnsignedLong(~a)}; }
}
