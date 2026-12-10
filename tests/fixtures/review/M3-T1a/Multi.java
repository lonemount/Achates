// achates-fixture
// source: promoted:review-M3-T1a
// feature: Multi
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: cube(III)[[[I
// bound: a in -2..4, b in -2..4, c in -2..4
// method: cell3([[[IIII)I
// method: set3([[[IIIII)V
// method: sumRows([[I)I
// method: bools(I)[[Z
// bound: n in -2..5
// method: rowsOf([JI)[[J
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
package review;

// Reviewer fixture (M3-T1a, L23, L26 and section 1): three dimensions, allocated (`multianewarray` with three counts, every
// inner array a new object), read and written through rows in locals (`t := x[i]`, then `t[j]`, then the element), a
// `boolean[][]`, and `new long[n][]` refused for its `null` rows.
public class Multi {
    public static int[][][] cube(int a, int b, int c) {
        int[][][] x = new int[a][b][c];
        x[0][0][0] = 1;
        return x;
    }

    public static int cell3(int[][][] x, int i, int j, int k) {
        return x[i][j][k];
    }

    public static void set3(int[][][] x, int i, int j, int k, int v) {
        x[i][j][k] = v;
    }

    public static long[][] rowsOf(long[] r, int n) {
        long[][] g = new long[n][];
        return g;
    }

    public static int sumRows(int[][] g) {
        int s = 0;
        for (int i = 0; i < g.length; i++) {
            int[] r = g[i];
            for (int j = 0; j < r.length; j++) {
                s += r[j];
            }
        }
        return s;
    }

    public static boolean[][] bools(int n) {
        boolean[][] b = new boolean[n][n];
        b[0][0] = true;
        return b;
    }
}
