// achates-fixture
// source: jvm-spec
// feature: StaticTable2D
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec;

// A `static final int[][]` with three rows of three, built in `<clinit>` by `anewarray [I`, the row arrays and `aastore`
// (L38.3: `anewarray` only of an array type of 2.7, with its count pushed just before). No row is shared and none is `null`.
// The methods read one cell, a whole row through a local that borrows the row (`int[] row = GRID[r]`: a row reborrow of the
// `statics` rule, docs/ownership.md section 6), and the outer length.
public final class StaticTable2D {
    static final int[][] GRID = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};

    static int at(int r, int c) {
        return GRID[r][c];
    }

    static int rowSum(int r) {
        int[] row = GRID[r];
        int s = 0;
        for (int i = 0; i < row.length; i++) {
            s += row[i];
        }
        return s;
    }

    static int trace() {
        int s = 0;
        for (int i = 0; i < GRID.length; i++) {
            s += GRID[i][i];
        }
        return s;
    }

    static int rows() {
        return GRID.length;
    }
}
