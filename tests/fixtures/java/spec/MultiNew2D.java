// achates-fixture
// source: jvm-spec
// feature: MultiNew2D
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: make
// bound: n in -2..6, m in -2..6
// method: shape
// bound: n in -2..6, m in -2..6
// method: sumOfNew
// bound: n in -2..6, m in -2..6
// method: identity
// bound: n in -2..6

package spec;

// multianewarray [[I 2: both counts are checked first (a negative one throws NegativeArraySizeException) and every inner array
// is made and zero-filled. `make` returns the new tree; `shape` reads its lengths; `sumOfNew` reads every cell (all zero) and
// adds the number of cells; `identity` writes the diagonal of a square.
public final class MultiNew2D {
    static int[][] make(int n, int m) { return new int[n][m]; }
    static int shape(int n, int m) {
        int[][] g = new int[n][m];
        return g.length * 1000 + (g.length == 0 ? 0 : g[0].length);
    }
    static int sumOfNew(int n, int m) {
        int[][] g = new int[n][m];
        int s = 0;
        for (int i = 0; i < g.length; i++) {
            for (int j = 0; j < g[i].length; j++) { s += g[i][j] + 1; }
        }
        return s;
    }
    static int[][] identity(int n) {
        int[][] g = new int[n][n];
        for (int i = 0; i < n; i++) { g[i][i] = 1; }
        return g;
    }
}
