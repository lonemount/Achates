// achates-fixture
// source: pitfall
// feature: PitCompareSigned
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:compare-signed@int, pitfall:compare-signed@long

package pitfall;

// Pitfall: every `int` and `long` comparison of the JVM is signed (JVMS 6.5: `if_icmp<cond>`, `lcmp`), and unsigned code in Rust
// or C reads the same bits differently. `0x80000000` is MIN and is less than 0 and than every other `int` (`minLessThan`); a
// value above MAX/2 is still positive and is greater than a small one; adding to a value near MAX makes it negative and so
// less. `highBit` tests the sign two ways, `lessAfterAdd` compares after a wrapping addition, `absNeg` takes the absolute
// value by hand, which is still negative for MIN. `unsignedLess` is the usual flip-the-sign-bit way to compare as unsigned.
// The `long` versions have the same shape.
public final class PitCompareSigned {
    static boolean minLessThan(int x) { return Integer.MIN_VALUE < x; }
    static boolean aboveHalf(int x) { return x > 0x40000000; }
    static boolean highBit(int x) { return x < 0; }
    static boolean highBitShift(int x) { return (x >>> 31) != 0; }
    static boolean lessAfterAdd(int x) { return x + 1 < x; }
    static int absNeg(int x) {
        int a = x < 0 ? -x : x;
        return a < 0 ? 1 : 0;
    }
    static boolean unsignedLess(int a, int b) { return (a ^ Integer.MIN_VALUE) < (b ^ Integer.MIN_VALUE); }
    static boolean maxAgainstMin(int a, int b) { return a > b; }
    static boolean aboveHalfLong(long x) { return x > 0x4000000000000000L; }
    static boolean highBitLong(long x) { return x < 0L; }
    static boolean lessAfterAddLong(long x) { return x + 1L < x; }
    static boolean unsignedLessLong(long a, long b) { return (a ^ Long.MIN_VALUE) < (b ^ Long.MIN_VALUE); }
    static int signedMax(int a, int b) {
        if (a > b) return a;
        return b;
    }
}
