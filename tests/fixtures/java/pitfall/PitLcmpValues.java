// achates-fixture
// source: pitfall
// feature: PitLcmpValues
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:lcmp-values@long, pitfall:overflow@long

package pitfall;

// Pitfall: `lcmp` pushes -1, 0 or 1 (JVMS 6.5), never the difference of the operands, and a comparison of two `long`s is not a
// comparison of their `int` truncations or of their difference. `sign3` returns the three values; `viaDiff` tests `a - b` (which wraps
// when `a` and `b` are far apart: MAX minus MIN is -1); `viaTrunc` tests `(int) (a - b)`, which loses everything above 2^31; `farApart`
// is true for two values that differ by more than 2^31; `cmpSum` uses the three-way result as a number, so that 1 and -1
// differ from 0 and from each other. `twoWay` calls the comparison in both orders.
public final class PitLcmpValues {
    static int sign3(long a, long b) {
        if (a < b) return -1;
        if (a == b) return 0;
        return 1;
    }
    static boolean viaDiff(long a, long b) { return a - b > 0L; }
    static boolean viaTrunc(long a, long b) { return (int) (a - b) > 0; }
    static boolean direct(long a, long b) { return a > b; }
    static boolean farApart(long a, long b) { return a - b > 2147483647L || b - a > 2147483647L; }
    static int cmpSum(long a, long b, long c) { return sign3(a, b) * 9 + sign3(b, c) * 3 + sign3(a, c); }
    static int twoWay(long a, long b) { return sign3(a, b) * 10 + sign3(b, a); }
    static int truncOnly(long a, long b) {
        if ((int) a < (int) b) return -1;
        if ((int) a == (int) b) return 0;
        return 1;
    }
}
