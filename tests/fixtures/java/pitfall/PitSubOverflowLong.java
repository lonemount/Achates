// achates-fixture
// source: pitfall
// feature: PitSubOverflowLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall;

// Pitfall: long subtraction wraps: MIN - 1 == MAX, 0 - MIN == MIN.
public final class PitSubOverflowLong {
    public static long sub(long a, long b) { return a - b; }
    public static long subOne(long a) { return a - 1L; }
    public static long fromZero(long b) { return 0L - b; }
    public static long subMax(long a) { return a - Long.MAX_VALUE; }
    public static long subMin(long a) { return a - Long.MIN_VALUE; }
}
