// achates-fixture
// source: pitfall
// feature: PitNegMinLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall;

// Pitfall: -MIN == MIN for long.
public final class PitNegMinLong {
    public static long neg(long a) { return -a; }
    public static long negNeg(long a) { return -(-a); }
    public static long negMinPlusMin(long a) { return -a + a; }
    public static long subFromZero(long a) { return 0L - a; }
}
