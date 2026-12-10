// achates-fixture
// source: pitfall
// feature: PitDivMinLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@long

package pitfall;

// Corner (JVMS 6.5 ldiv): MIN / -1 does not throw; the result is MIN.
public final class PitDivMinLong {
    public static long div(long a, long b) { return a / b; }
    public static long divByNegOne(long a) { return a / -1L; }
    public static long minDivBy(long b) { return Long.MIN_VALUE / b; }
    public static long divThenNeg(long a) { return -(a / -1L); }
}
