// achates-fixture
// source: pitfall
// feature: PitMulOverflowLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall;

// Pitfall: the long product wraps to 64 bits.
public final class PitMulOverflowLong {
    public static long mul(long a, long b) { return a * b; }
    public static long square(long a) { return a * a; }
    public static long mulMax(long a) { return a * Long.MAX_VALUE; }
    public static long mulMin(long a) { return a * Long.MIN_VALUE; }
    public static long mulTwoPow32(long a) { return a * 4294967296L; }
}
