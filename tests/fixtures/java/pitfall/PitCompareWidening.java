// achates-fixture
// source: pitfall
// feature: PitCompareWidening
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:compare-widening@int, pitfall:compare-widening@long

package pitfall;

// Pitfall: comparing an `int` with a `long` widens the `int` (`i2l`, JVMS 6.5) and compares as `long`s, and the widening keeps
// the sign: `-1` is `-1L`, not `0xFFFFFFFFL`. Narrowing the `long` instead (`l2i`) throws the high bits away, so a `long` of
// 2^32 equals the `int` 0 that way and not the other. `eqWiden` and `eqNarrow` are the two ways to compare, `unsignedEq` masks the
// `int` to its 32 bits (`-1` equals 4294967295L), `ltWiden` and `ltNarrow` do the same for `<`. `sumWide` widens one operand
// before the addition and `sumNarrow` after it: the second wraps. `fitsInt` is the usual range check `(long) (int) x == x`.
public final class PitCompareWidening {
    static boolean eqWiden(int a, long b) { return a == b; }
    static boolean eqNarrow(int a, long b) { return a == (int) b; }
    static boolean unsignedEq(int a, long b) { return (a & 0xFFFFFFFFL) == b; }
    static boolean ltWiden(int a, long b) { return a < b; }
    static boolean ltNarrow(int a, long b) { return a < (int) b; }
    static boolean sumWide(int a, int b) { return (long) a + b > Integer.MAX_VALUE; }
    static boolean sumNarrow(int a, int b) { return a + b > Integer.MAX_VALUE - 1; }
    static boolean sumNarrowLong(int a, int b) { return (long) (a + b) > Integer.MAX_VALUE - 1L; }
    static boolean fitsInt(long x) { return (long) (int) x == x; }
    static boolean negIsHigh(int a) { return a < 0 && (a & 0xFFFFFFFFL) > Integer.MAX_VALUE; }
    static int order(int a, long b) {
        if (a > b) return 1;
        if (a == b) return 0;
        return -1;
    }
}
