// achates-fixture
// source: pitfall
// feature: PitDivMinInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@int

package pitfall;

// Corner (JVMS 6.5 idiv): MIN / -1 does not throw; the result is MIN. The Rust `/` panics on it.
public final class PitDivMinInt {
    public static int div(int a, int b) { return a / b; }
    public static int divByNegOne(int a) { return a / -1; }
    public static int minDivBy(int b) { return Integer.MIN_VALUE / b; }
    public static int divThenNeg(int a) { return -(a / -1); }
}
