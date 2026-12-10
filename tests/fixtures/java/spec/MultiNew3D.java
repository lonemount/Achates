// achates-fixture
// source: jvm-spec
// feature: MultiNew3D
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: makeLong
// bound: a in -2..4, b in -2..4, c in -2..4
// method: makeByte
// bound: a in -2..4, b in -2..4, c in -2..4
// method: corner
// bound: a in -2..4, b in -2..4, c in -2..4
// method: cells
// bound: a in -2..4, b in -2..4, c in -2..4

package spec;

// multianewarray with three counts, on a long and on a byte leaf: the leaves are zero, every middle array is made, any
// negative count throws. `corner` writes the last cell (a long write three rows down) and sums the whole tree; `cells` counts
// the cells by walking the lengths.
public final class MultiNew3D {
    static long[][][] makeLong(int a, int b, int c) { return new long[a][b][c]; }
    static byte[][][] makeByte(int a, int b, int c) { return new byte[a][b][c]; }
    static long corner(int a, int b, int c) {
        long[][][] g = new long[a][b][c];
        if (a > 0 && b > 0 && c > 0) { g[a - 1][b - 1][c - 1] = -1L; }
        long s = 0L;
        for (int i = 0; i < g.length; i++) {
            for (int j = 0; j < g[i].length; j++) {
                for (int k = 0; k < g[i][j].length; k++) { s += g[i][j][k]; }
            }
        }
        return s;
    }
    static int cells(int a, int b, int c) {
        byte[][][] g = new byte[a][b][c];
        int n = 0;
        for (int i = 0; i < g.length; i++) {
            for (int j = 0; j < g[i].length; j++) { n += g[i][j].length; }
        }
        return n;
    }
}
