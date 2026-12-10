// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveIntoRow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: put
// bound: k in -3..40
// method: putTwo
// bound: k in -3..40

package ownership;

// A fresh row moved into a slot of a parameter's array: `m[i] = new int[k]` is the move of docs/ownership.md section 2 (the tree
// of A(s) becomes element `i`), and `m` is written. Two different fresh arrays go to two slots; neither is stored twice.
public final class OwnFreshMoveIntoRow {
    static void put(int[][] m, int i, int k) { m[i] = new int[k]; }
    static void putTwo(int[][] m, int k) {
        m[0] = new int[k];
        m[1] = new int[k + 1];
    }
}
