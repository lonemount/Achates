// achates-fixture
// source: ownership-rule
// feature: OwnMovePartOfFresh
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMovePartOfFreshDriver#run
// covers: rule:fresh-allocations

package ownership;

// A part of a fresh array stored elsewhere: `g[0]` has the path (A(s), 0), not the bare root (A(s)), so storing it is not a move
// and the row would be in two trees. The method also returns `g`, so that both places are still reachable after the call:
// without it the sharing would be invisible to the monitor (docs/ownership.md section 6, `fresh-allocations`).
public final class OwnMovePartOfFresh {
    static int[][] partOfFresh(int[][] m) {
        int[][] g = new int[2][3];
        m[0] = g[0];
        return g;
    }
}

final class OwnMovePartOfFreshDriver {
    static void run() {
        int[][] m = new int[1][1];
        int[][] g = OwnMovePartOfFresh.partOfFresh(m);
        g[0][0] = 3;
        if (m[0][0] != 3) { throw new IllegalStateException("not shared"); }
    }
}
