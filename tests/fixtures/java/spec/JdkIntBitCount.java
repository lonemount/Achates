// achates-fixture
// source: jvm-spec
// feature: JdkIntBitCount
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Integer.bitCount(I)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Integer.bitCount`). It counts the one bits of the 32-bit
// pattern, so -1 is 32 and `MIN` is 1: a negative operand is not taken as its absolute value. `popSum` adds the counts of an
// array, `hamming` counts the bits in which two ints differ, `parity` is the low bit of the count, and `bitCountSingleBits`
// sweeps the single-bit inputs (all 1) and the masks `(1 << i) - 1` (count `i`).
public final class JdkIntBitCount {
    static int bits(int x) { return Integer.bitCount(x); }
    static int bitsZero() { return Integer.bitCount(0); }
    static int bitsMin() { return Integer.bitCount(Integer.MIN_VALUE); }
    static int bitsMax() { return Integer.bitCount(Integer.MAX_VALUE); }
    static int bitsMinusOne() { return Integer.bitCount(-1); }
    static int hamming(int a, int b) { return Integer.bitCount(a ^ b); }
    static int parity(int x) { return Integer.bitCount(x) & 1; }
    static int bitCountSingleBits() {
        int s = 0;
        for (int i = 0; i < 32; i++) { s += (i + 1) * Integer.bitCount(1 << i) + (i + 3) * Integer.bitCount((1 << i) - 1); }
        return s;
    }
    static int popSum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Integer.bitCount(a[i]); }
        return s;
    }
}
