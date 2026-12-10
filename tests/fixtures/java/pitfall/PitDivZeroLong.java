// achates-fixture
// source: pitfall
// feature: PitDivZeroLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long

package pitfall;

// Corner (JVMS 6.5 ldiv, lrem): a zero divisor throws ArithmeticException, also when the dividend is 0.
public final class PitDivZeroLong {
    public static long div(long a, long b) { return a / b; }
    public static long rem(long a, long b) { return a % b; }
    public static long divByZero(long a) { return a / 0L; }
    public static long remByZero(long a) { return a % 0L; }
    public static long zeroDiv(long b) { return 0L / b; }
    public static long zeroRem(long b) { return 0L % b; }
}
