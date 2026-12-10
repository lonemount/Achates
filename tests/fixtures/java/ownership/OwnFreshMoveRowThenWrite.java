// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveRowThenWrite
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: moveThenWrite
// method: moveThenFill
// bound: k in -3..40
// method: writeThenMove
// method: moveThenReadBack

package ownership;

// A fresh row moved into a slot, then written through the local: after the move the local is bound to the slot, `(P(0), i)`,
// and the write is a write of `m` (docs/ownership.md section 11 example 3: `moveThenWrite`). The model rewrites the path, so
// the write lands in the slot. `writeThenMove` writes first, while the array is still its own root.
public final class OwnFreshMoveRowThenWrite {
    static void moveThenWrite(int[][] m) { int[] t = new int[4]; m[0] = t; t[0] = 1; }
    static void moveThenFill(int[][] m, int i, int k) {
        int[] t = new int[k];
        m[i] = t;
        for (int j = 0; j < t.length; j++) { t[j] = j + 1; }
    }
    static void writeThenMove(int[][] m, int i) {
        int[] t = new int[4];
        t[1] = 5;
        m[i] = t;
    }
    static int moveThenReadBack(int[][] m, int i) {
        int[] t = new int[3];
        m[i] = t;
        t[2] = 8;
        return m[i][2];
    }
}
