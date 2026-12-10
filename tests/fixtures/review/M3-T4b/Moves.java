// achates-fixture
// source: promoted:review-M3-T4b
// feature: Moves
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: freshReturnedAfterWrites(I)[I
// bound: n in -2..6
// method: freshGridReturned(I)[[I
// bound: n in -2..4
// method: moveIntoFreshThenRow(I)I
// bound: n in -2..4
// method: threeDeep([[[III)V
// method: longFresh(I)[J
// bound: n in -2..4
// method: moveInBothArms([[III)I
// method: moveThenReadOldLocal([[II)I
// method: freshCopiedThenMoved([[I)I
// method: returnRowOfParam([[II)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: MovesDriver#run

package review;

// Reviewer fixture (M3-T4b, docs/naming.md "A move copies the tree", "An allocation makes a root", "A fresh array that is returned is
// returned from its root"). A fresh array written in a loop and returned (freshReturnedAfterWrites: the result is the root's final tree,
// not the snapshot of the allocation), a fresh array moved into a fresh matrix that is returned (freshGridReturned), a fresh row moved
// and then read through the matrix and through its old local (moveIntoFreshThenRow), a chain of two moves into a three-dimensional
// parameter followed by writes through the old locals and through the parameter (threeDeep), a fresh long array (longFresh), a move in
// each arm of an if with a write after the join (moveInBothArms: the resolution rebinds both), a move followed by a read of the moved
// array's element through the old local (moveThenReadOldLocal), and a fresh array copied into a second local before the move
// (freshCopiedThenMoved: both locals are rebound). returnRowOfParam returns a row of a parameter: ALIAS_RETURN (the witness keeps both
// places reachable).
public class Moves {
    static int[] freshReturnedAfterWrites(int n) { int[] t = new int[n]; for (int i = 0; i < n; i++) { t[i] = i * i; } return t; }
    static int[][] freshGridReturned(int n) { int[][] g = new int[n][2]; int[] r = new int[3]; g[0] = r; r[0] = 9; g[1][1] = 8; return g; }
    static int moveIntoFreshThenRow(int n) { int[][] g = new int[n][3]; int[] r = new int[1]; g[0] = r; g[0][0] = 5; return r[0] * 10 + g[0].length + g.length; }
    static void threeDeep(int[][][] z, int i, int j) { int[][] q = new int[2][2]; int[] r = new int[3]; q[0] = r; z[i] = q; r[2] = 7; z[i][1][0] = 3; q[1][1] = j; }
    static long[] longFresh(int n) { long[] l = new long[n]; l[0] = -1L; l[n - 1] = l[0] * 3; return l; }
    static int moveInBothArms(int[][] m, int i, int c) { int[] t; if (c > 0) { t = new int[2]; m[i] = t; } else { t = new int[3]; m[i] = t; } t[0] = c; return m[i][0] * 10 + m[i].length; }
    static int moveThenReadOldLocal(int[][] m, int i) { int[] t = new int[2]; t[1] = 4; m[i] = t; m[i][0] = 6; return t[0] * 10 + t[1]; }
    static int freshCopiedThenMoved(int[][] m) { int[] t = new int[2]; int[] u = t; m[0] = t; u[0] = 3; t[1] = 4; return m[0][0] * 10 + u[1]; }
    static int[] returnRowOfParam(int[][] m, int i) { return m[i]; }
}

class MovesDriver {
    static void run() { int[][] m = new int[2][2]; int[] r = Moves.returnRowOfParam(m, 1); r[0] = 1; m[1][1] = r[0]; }
}
