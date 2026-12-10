// achates-fixture
// source: pitfall
// feature: PitMulOverflowInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int, pitfall:overflow@long

package pitfall;

// Pitfall: the int product wraps to 32 bits. `(long) (a * b)` widens the wrapped product;
// `(long) a * b` widens first and does not wrap. The two long-valued methods use `lmul` only in the second.
public final class PitMulOverflowInt {
    public static int mul(int a, int b) { return a * b; }
    public static int square(int a) { return a * a; }
    public static int mulMax(int a) { return a * Integer.MAX_VALUE; }
    public static int mulMin(int a) { return a * Integer.MIN_VALUE; }
    public static long widenAfter(int a, int b) { return (long) (a * b); }
    public static long widenBefore(int a, int b) { return (long) a * b; }
}
