// achates-fixture
// source: pitfall
// feature: PitNegMinInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall;

// Pitfall: -MIN == MIN for int, so negation is not an involution on the whole range and has no positive result at MIN.
public final class PitNegMinInt {
    public static int neg(int a) { return -a; }
    public static int negNeg(int a) { return -(-a); }
    public static int negMinPlusMin(int a) { return -a + a; }
    public static int subFromZero(int a) { return 0 - a; }
}
