// achates-fixture
// source: pitfall
// feature: PitAddOverflowLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall;

// Pitfall: long addition wraps modulo 2^64.
public final class PitAddOverflowLong {
    public static long add(long a, long b) { return a + b; }
    public static long addOne(long a) { return a + 1L; }
    public static long addMax(long a) { return a + Long.MAX_VALUE; }
    public static long addMin(long a) { return a + Long.MIN_VALUE; }
    public static long sum3(long a, long b, long c) { return a + b + c; }
}
