// achates-fixture
// source: pitfall
// feature: PitAddOverflowInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall;

// Pitfall: int addition wraps modulo 2^32; Rust's `+` panics (debug) or needs wrapping_add.
// The constant forms `x + 1` (MAX + 1 == MIN) and `x + MAX` are there beside the two-parameter sum.
public final class PitAddOverflowInt {
    public static int add(int a, int b) { return a + b; }
    public static int addOne(int a) { return a + 1; }
    public static int addMax(int a) { return a + Integer.MAX_VALUE; }
    public static int addMin(int a) { return a + Integer.MIN_VALUE; }
    public static int sum3(int a, int b, int c) { return a + b + c; }
}
