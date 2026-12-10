// achates-fixture
// source: ownership-rule
// feature: OwnExternalModeled
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models

package ownership;

// Calls of rows of docs/ir-spec.md 7.2's table that E2 links: `Math.abs(I)I`, `Integer.bitCount(I)I` and `System.arraycopy` between two
// `int[]` parameters. The scalar rows read and write no heap shape; `arraycopy` reads `src` and `src[*]` and writes `dst[*]`
// (docs/ownership.md 5.2). The two arrays are distinct parameters (the `disjoint` word), so rule 3 of 5.1 finds no overlap. In
// `copyThenRead` the later read of `dst[0]` sees the copied cell: the write-back of the callee's model is a write through `dst`.
// A copy that is out of range throws `ArrayIndexOutOfBoundsException` before it writes, a null array `NullPointerException` first
// (docs/naming.md, "Behaviour on the pinned JDK"); the differential's edge values for `n` reach both.
public final class OwnExternalModeled {
    static int absOf(int x) { return Math.abs(x); }

    static int bits(int x) { return Integer.bitCount(x); }

    static int absBits(int x) { return Integer.bitCount(Math.abs(x)); }

    static void copy(int[] src, int[] dst, int n) { System.arraycopy(src, 0, dst, 0, n); }

    static int copyThenRead(int[] src, int[] dst, int n) {
        System.arraycopy(src, 0, dst, 0, n);
        return dst[0];
    }
}
