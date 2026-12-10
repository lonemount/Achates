// achates-fixture
// source: pitfall
// feature: PitBoolFromInt
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bool-from-int

package pitfall;

// Pitfall: an int is not a boolean. In Rust `x != 0` and `x & 1 == 1` need an explicit comparison, and a `bool` cast to an
// integer is not `x`. In the JVM both Java forms compile to a branch and the `boolean` comes back as the int 0 or 1. The
// forms are not the same test: `nonZero` is true for 2, `lowBit` is not; `oddByRem` (`x % 2 == 1`) is false for every negative
// odd `x` (the remainder of -3 is -1), `lowBit` is true for them; `truncated` tests the low 32 bits of a `long` and `wide` the
// whole `long` (a value that is 2^32 is zero as an `int`). `anyShared` tests `a & b`.
public final class PitBoolFromInt {
    static boolean nonZero(int x) { return x != 0; }
    static boolean lowBit(int x) { return (x & 1) == 1; }
    static boolean lowBitNe(int x) { return (x & 1) != 0; }
    static boolean oddByRem(int x) { return x % 2 == 1; }
    static boolean oddAbs(int x) { return x % 2 != 0; }
    static boolean truncated(long x) { return (int) x != 0; }
    static boolean wide(long x) { return x != 0L; }
    static boolean anyShared(int a, int b) { return (a & b) != 0; }
    static int asInt(int x) { return nonZero(x) ? 1 : 0; }
    static int flagSum(int x) {
        int s = 0;
        if ((x & 1) == 1) s += 1;
        if ((x & 2) != 0) s += 2;
        if (x < 0) s += 4;
        return s;
    }
}
