// achates-fixture
// source: jvm-spec
// feature: JdkLongNlz
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Long.numberOfLeadingZeros(J)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Long.numberOfLeadingZeros`). The 64-bit pattern:
// 64 for 0, 0 for every negative value, 63 for 1, and a value that fits in 32 bits has at least 32. The result is an `int`.
// `highWordOnly` has bits only above bit 31, where a model that truncated the operand to `int` would answer 32 for them.
// `nlzSingleBits` sweeps `1L << i` for the 64 bit positions.
public final class JdkLongNlz {
    static int nlz(long x) { return Long.numberOfLeadingZeros(x); }
    static int nlzZero() { return Long.numberOfLeadingZeros(0L); }
    static int nlzMin() { return Long.numberOfLeadingZeros(Long.MIN_VALUE); }
    static int nlzMax() { return Long.numberOfLeadingZeros(Long.MAX_VALUE); }
    static int nlzMinusOne() { return Long.numberOfLeadingZeros(-1L); }
    static int nlzIntMax() { return Long.numberOfLeadingZeros(0xFFFFFFFFL); }
    static int highWordOnly(int x) { return Long.numberOfLeadingZeros(((long) x) << 32); }
    static int bitLength(long x) { return 64 - Long.numberOfLeadingZeros(x); }
    static int nlzSingleBits() {
        int s = 0;
        for (int i = 0; i < 64; i++) { s += (i + 1) * Long.numberOfLeadingZeros(1L << i); }
        return s;
    }
    static int nlzSum(long[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Long.numberOfLeadingZeros(a[i]); }
        return s;
    }
}
