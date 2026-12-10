// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveIntoFresh
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: replaceRow
// bound: n in -3..10
// method: buildGrid
// bound: n in -3..10

package ownership;

// A fresh row moved into a slot of another fresh array (`new int[2][3]` is a multianewarray with every dimension, so no slot is
// null). The slot's array is `A(s1)`, the row `A(s2)`; after the move the local is bound to `(A(s1), 1)`, and the whole grid
// is returned: no parameter's tree holds it.
public final class OwnFreshMoveIntoFresh {
    static int[][] replaceRow(int n, int v) {
        int[][] g = new int[2][3];
        int[] t = new int[n];
        g[1] = t;
        t[0] = v;
        return g;
    }
    static int[][] buildGrid(int n, int v) {
        int[][] g = new int[3][2];
        g[0] = new int[n];
        g[0][1] = v;
        return g;
    }
}
