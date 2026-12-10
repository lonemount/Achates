// achates-fixture
// source: pitfall
// feature: PitBoundsMulti
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: dims2
// bound: n in -3..6, m in -3..6
// method: inner
// bound: n in -3..6, m in -3..6
// method: read
// bound: n in -2..4, m in -2..4
// method: fillSum
// bound: n in -3..6, m in -3..6
// method: dims3
// bound: a in -2..4, b in -2..4, c in -2..4
// method: bytes3
// bound: a in -2..4, b in -2..4, c in -2..4
// method: negInnerZeroOuter
// method: negMiddle
// bound: a in -2..40

package pitfall;

// Pitfall: multianewarray takes every count, and a zero or a negative one decides the outcome. Any negative count throws
// NegativeArraySizeException (JVMS 6.5), including a count that sits behind a zero one: `new int[0][m]` allocates no inner array,
// and still throws for a negative `m`, so `negInnerZeroOuter` has no bound on m. `negMiddle` throws for every `a` and `c`
// because its middle count is -1, but the pinned JVM allocates the outer array before it looks at the later counts, so a huge
// `a` is an OutOfMemoryError there (outside the promise): `a` is bounded, `c` is not (nothing below the -1 is allocated). A zero
// inner count builds n empty rows, whose reads throw ArrayIndexOutOfBoundsException (`read`,
// `inner`). Java only: Kotlin has no multianewarray from source.
public final class PitBoundsMulti {
    static int dims2(int n, int m) { return new int[n][m].length; }
    static int inner(int n, int m) {
        int[][] g = new int[n][m];
        return n == 0 ? -7 : g[0].length;
    }
    static int read(int n, int m, int i, int j) { int[][] g = new int[n][m]; return g[i][j]; }
    static int fillSum(int n, int m) {
        int[][] g = new int[n][m];
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) { g[i][j] = i * 10 + j; s += g[i][j]; }
        }
        return s;
    }
    static int dims3(int a, int b, int c) { return new long[a][b][c].length; }
    static int bytes3(int a, int b, int c) {
        byte[][][] g = new byte[a][b][c];
        return a == 0 || b == 0 ? -7 : g[0][0].length;
    }
    static int negInnerZeroOuter(int m) { return new int[0][m].length; }
    static int negMiddle(int a, int c) { return new int[a][-1][c].length; }
}
