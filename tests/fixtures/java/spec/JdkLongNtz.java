// achates-fixture
// source: jvm-spec
// feature: JdkLongNtz
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Long.numberOfTrailingZeros(J)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Long.numberOfTrailingZeros`). 64 for 0, 0 for an
// odd value, 63 for `MIN`. `lowWordZero` has no bit below bit 32, where a model on the low word alone would answer 32 or 0.
public final class JdkLongNtz {
    static int ntz(long x) { return Long.numberOfTrailingZeros(x); }
    static int ntzZero() { return Long.numberOfTrailingZeros(0L); }
    static int ntzMin() { return Long.numberOfTrailingZeros(Long.MIN_VALUE); }
    static int ntzMax() { return Long.numberOfTrailingZeros(Long.MAX_VALUE); }
    static int ntzMinusOne() { return Long.numberOfTrailingZeros(-1L); }
    static int lowWordZero(int x) { return Long.numberOfTrailingZeros(((long) x) << 32); }
    static int lowestBitIndex(long x) { return x == 0L ? -1 : Long.numberOfTrailingZeros(x); }
    static int ntzSingleBits() {
        int s = 0;
        for (int i = 0; i < 64; i++) { s += (i + 1) * Long.numberOfTrailingZeros(1L << i); }
        return s;
    }
    static int ntzSum(long[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Long.numberOfTrailingZeros(a[i]); }
        return s;
    }
}
