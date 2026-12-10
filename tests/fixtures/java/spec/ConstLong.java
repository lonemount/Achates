// achates-fixture
// source: jvm-spec
// feature: ConstLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// lconst_0, lconst_1 and ldc2_w (2, -1, 5, 2^31, 2^32, MAX, MIN, a hex literal with the sign bit set, a folded shift). `cWidenedInt`
// returns the int constant 7 from a long method, which the compiler turns into lconst/ldc2_w, not into i2l.
public final class ConstLong {
    static long cZero() { return 0L; }
    static long cOne() { return 1L; }
    static long cTwo() { return 2L; }
    static long cMinus1() { return -1L; }
    static long cFive() { return 5L; }
    static long cIntMaxPlus1() { return 2147483648L; }
    static long cPow32() { return 4294967296L; }
    static long cMax() { return 9223372036854775807L; }
    static long cMin() { return -9223372036854775808L; }
    static long cHex() { return 0xCAFEBABE12345678L; }
    static long cShifted() { return 1L << 40; }
    static long cWidenedInt() { return 7; }

    static long addBig(long x) { return x + 4294967296L; }
    static long addOne(long x) { return x + 1L; }
    static long mulMinusOne(long x) { return x * -1L; }
    static long xorMin(long x) { return x ^ -9223372036854775808L; }
}
