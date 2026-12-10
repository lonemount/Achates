// achates-fixture
// source: jvm-spec
// feature: ConvI2L
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// i2l: sign extension. `sumThenWiden` adds in int (and wraps) before widening; `widenThenSum` widens before adding.
public final class ConvI2L {
    static long widen(int x) { return x; }
    static long widenThenSum(int a, int b) { return (long) a + b; }
    static long sumThenWiden(int a, int b) { return (long) (a + b); }
    static long mulWide(int a, int b) { return (long) a * b; }
    static long mulNarrow(int a, int b) { return a * b; }
    static long negWiden(int a) { return -(long) a; }
    static long widenShift(int a) { return (long) a << 32; }
    static long widenMask(int a) { return a & 0xFFFFFFFFL; }
    static long widenBoth(int a, long b) { return a + b; }
}
