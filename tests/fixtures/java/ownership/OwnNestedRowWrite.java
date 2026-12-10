// achates-fixture
// source: ownership-rule
// feature: OwnNestedRowWrite
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership;

// `m[i][j] = x` on an int[][] parameter: aaload of the row, then an iastore into it. The row is a reborrow of the slot, the
// write is a write of the parameter `m` (docs/ownership.md section 11 example 1: `rowWrite`).
public final class OwnNestedRowWrite {
    static void rowWrite(int[][] m, int i, int j, int x) { m[i][j] = x; }
    static void rowAdd(int[][] m, int i, int j, int x) { m[i][j] += x; }
    static void cube(int[][][] c, int i, int j, int k, int x) { c[i][j][k] = x; }
}
