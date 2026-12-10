// achates-fixture
// source: jvm-spec
// feature: JdkMathAbs
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Math.abs(I)I` and `Math.abs(J)J`, two rows of the JDK table (docs/ir-spec.md 7.2 E1; the model is docs/naming.md's `abs_i` and
// `abs_j`). The pinned JDK negates with wrap-around, so `abs(MIN)` is `MIN` at both widths and stays negative (JLS 15.15.4's
// two's-complement negation, the JDK's `(a < 0) ? -a : a`). `absNegative` makes that visible as a `boolean`: it is true for exactly
// `MIN`. `absOfMinInt` and `absOfMinLong` pass the constant `MIN` (javac and ECJ do not fold a call, so the call stays).
public final class JdkMathAbs {
    static int absI(int x) { return Math.abs(x); }
    static long absJ(long x) { return Math.abs(x); }
    static int absOfMinInt() { return Math.abs(Integer.MIN_VALUE); }
    static long absOfMinLong() { return Math.abs(Long.MIN_VALUE); }
    static boolean absNegative(int x) { return Math.abs(x) < 0; }
    static boolean absNegativeLong(long x) { return Math.abs(x) < 0L; }
    static int absDiff(int a, int b) { return Math.abs(a - b); }
    static long absDiffLong(long a, long b) { return Math.abs(a - b); }
    static int absTwice(int x) { return Math.abs(Math.abs(x)); }
    static long absOfNarrowed(int x) { return Math.abs((long) x); }
    static int absSum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Math.abs(a[i]); }
        return s;
    }
    static long absSumLong(long[] a) {
        long s = 0L;
        for (int i = 0; i < a.length; i++) { s += Math.abs(a[i]); }
        return s;
    }
}
