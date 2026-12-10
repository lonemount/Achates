// achates-fixture
// source: jvm-spec
// feature: JdkIntNtz
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Integer.numberOfTrailingZeros(I)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Integer.numberOfTrailingZeros`). It counts the
// zero bits below the lowest set bit: 32 for 0, 0 for every odd value, 31 for `MIN`, and the index of the bit for `1 << i`.
// `lowestBitIndex` returns -1 for 0 by testing the input first; `isPowerOfTwoAt` combines it with a shift.
public final class JdkIntNtz {
    static int ntz(int x) { return Integer.numberOfTrailingZeros(x); }
    static int ntzZero() { return Integer.numberOfTrailingZeros(0); }
    static int ntzMin() { return Integer.numberOfTrailingZeros(Integer.MIN_VALUE); }
    static int ntzMax() { return Integer.numberOfTrailingZeros(Integer.MAX_VALUE); }
    static int ntzMinusOne() { return Integer.numberOfTrailingZeros(-1); }
    static int lowestBitIndex(int x) { return x == 0 ? -1 : Integer.numberOfTrailingZeros(x); }
    static boolean isPowerOfTwoAt(int x, int i) { return Integer.numberOfTrailingZeros(x) == i && (x >>> i) == 1; }
    static int ntzSingleBits() {
        int s = 0;
        for (int i = 0; i < 32; i++) { s += (i + 1) * Integer.numberOfTrailingZeros(1 << i); }
        return s;
    }
    static int ntzSum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Integer.numberOfTrailingZeros(a[i]); }
        return s;
    }
}
