// achates-fixture
// source: pitfall
// feature: PitIntToLongSign
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:sign-extension@int, pitfall:sign-extension@long

package pitfall;

// Pitfall: `i2l` sign-extends. `(long) x & 0xFFFFFFFFL` recovers the unsigned value of an int;
// `(long) x & 0xFFFFFFFF` does not (the int literal is sign-extended too).
public final class PitIntToLongSign {
    public static long widen(int x) { return x; }
    public static long widenCast(int x) { return (long) x; }
    public static long unsigned(int x) { return (long) x & 0xFFFFFFFFL; }
    public static long notUnsigned(int x) { return (long) x & 0xFFFFFFFF; }
    public static long widenShifted(int x) { return (long) x << 32; }
    public static long shiftedThenWidened(int x) { return (long) (x << 16); }
    public static long addWidened(int x, long y) { return x + y; }
    public static long mulWidened(int x, long y) { return x * y; }
    public static long sumOfInts(int a, int b) { return (long) a + b; }
    public static long sumOfIntsWrapped(int a, int b) { return a + b; }
}
