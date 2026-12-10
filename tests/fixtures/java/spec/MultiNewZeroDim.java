// achates-fixture
// source: jvm-spec
// feature: MultiNewZeroDim
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: zeroOuter
// method: negAfterZero
// method: zeroInner
// bound: n in -3..8
// method: zeroMiddle
// bound: a in -3..4, c in -3..4
// method: bothZero

package spec;

// multianewarray with a zero count. A zero outer count allocates nothing below it, but JVMS 6.5 still throws
// NegativeArraySizeException when a later count is negative: `negAfterZero(m)` throws for m < 0 and returns 0 otherwise, for
// every m (no inner array exists, so a huge m does not run out of memory). A zero inner count gives n empty rows.
public final class MultiNewZeroDim {
    static int zeroOuter(int m) { int[][] g = new int[0][m]; return g.length; }
    static int negAfterZero(int m) { return new int[0][m].length + 1; }
    static int zeroInner(int n) {
        int[][] g = new int[n][0];
        return g.length == 0 ? -1 : g[0].length + g.length;
    }
    static int zeroMiddle(int a, int c) {
        long[][][] g = new long[a][0][c];
        return g.length == 0 ? -1 : g[0].length + g.length;
    }
    static int bothZero() { int[][] g = new int[0][0]; return g.length; }
}
