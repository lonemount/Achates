// achates-fixture
// source: ownership-rule
// feature: OwnMoveIntoTwoRows
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveIntoTwoRowsDriver#run
// covers: rule:fresh-allocations

package ownership;

// One fresh row stored in a slot of each of two parameters' arrays: the second store has the path (P(0), 0), a path rooted
// at a parameter, so it is `ALIAS_STORE`. Afterwards `m[0]` and `n[0]` are one object that two disjoint arguments both reach.
public final class OwnMoveIntoTwoRows {
    static void moveBoth(int[][] m, int[][] n) { int[] t = new int[4]; m[0] = t; n[0] = t; }
}

final class OwnMoveIntoTwoRowsDriver {
    static void run() {
        int[][] m = new int[1][1];
        int[][] n = new int[1][1];
        OwnMoveIntoTwoRows.moveBoth(m, n);
        m[0][0] = 3;
        if (n[0][0] != 3) { throw new IllegalStateException("not shared"); }
    }
}
