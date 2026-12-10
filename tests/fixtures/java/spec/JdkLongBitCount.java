// achates-fixture
// source: jvm-spec
// feature: JdkLongBitCount
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Long.bitCount(J)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Long.bitCount`). The ones of the 64-bit pattern: -1 is 64, `MIN`
// is 1, `MAX` is 63. `halves` adds the counts of the two 32-bit words of its input and the count of the whole: they agree.
public final class JdkLongBitCount {
    static int bits(long x) { return Long.bitCount(x); }
    static int bitsZero() { return Long.bitCount(0L); }
    static int bitsMin() { return Long.bitCount(Long.MIN_VALUE); }
    static int bitsMax() { return Long.bitCount(Long.MAX_VALUE); }
    static int bitsMinusOne() { return Long.bitCount(-1L); }
    static int halves(long x) { return Long.bitCount(x >>> 32) + Long.bitCount(x & 0xFFFFFFFFL) - Long.bitCount(x); }
    static int hamming(long a, long b) { return Long.bitCount(a ^ b); }
    static int bitCountSingleBits() {
        int s = 0;
        for (int i = 0; i < 64; i++) { s += (i + 1) * Long.bitCount(1L << i) + (i + 3) * Long.bitCount((1L << i) - 1L); }
        return s;
    }
    static int popSum(long[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Long.bitCount(a[i]); }
        return s;
    }
}
