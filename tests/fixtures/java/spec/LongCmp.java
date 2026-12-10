// achates-fixture
// source: jvm-spec
// feature: LongCmp
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `lcmp` (JVMS 6.5) pushes -1, 0 or 1 and an `if<cond>` against zero tests it: the six relations of a `long` comparison, one
// method per source condition. Equal operands, a and a+1, MIN against MAX and a pair that differs by exactly 2^32 (equal as
// `int`s) are what the generated inputs reach. `viaInt` compares the truncated values and `viaLong` the full ones. `intLong`
// widens an `int` operand (`i2l` before `lcmp`); `zeroRight` and `bigConst` compare with `0L` and with a constant above 2^32.
public final class LongCmp {
    static int eq(long a, long b) {
        if (a == b) return 10;
        return 20;
    }
    static int ne(long a, long b) {
        if (a != b) return 10;
        return 20;
    }
    static int lt(long a, long b) {
        if (a < b) return 10;
        return 20;
    }
    static int ge(long a, long b) {
        if (a >= b) return 10;
        return 20;
    }
    static int gt(long a, long b) {
        if (a > b) return 10;
        return 20;
    }
    static int le(long a, long b) {
        if (a <= b) return 10;
        return 20;
    }
    static int viaInt(long a, long b) {
        if ((int) a == (int) b) return 1;
        return 0;
    }
    static int viaLong(long a, long b) {
        if (a == b) return 1;
        return 0;
    }
    static int intLong(int a, long b) {
        if (a < b) return -1;
        if (a > b) return 1;
        return 0;
    }
    static int zeroRight(long x) {
        if (x < 0L) return -1;
        if (x == 0L) return 0;
        return 1;
    }
    static int bigConst(long x) {
        if (x > 5000000000L) return 1;
        if (x <= -5000000000L) return -1;
        return 0;
    }
    static long maxLong(long a, long b) {
        long m = a;
        if (b > a) m = b;
        return m;
    }
    static boolean ltBool(long a, long b) { return a < b; }
}
