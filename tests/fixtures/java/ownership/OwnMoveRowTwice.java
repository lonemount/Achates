// achates-fixture
// source: ownership-rule
// feature: OwnMoveRowTwice
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveRowTwiceDriver#run
// covers: rule:fresh-allocations

package ownership;

// A fresh array stored into two slots: the first store is a move, after which `t` is bound to the slot (P(0), 0), so the
// second store puts a path rooted at a parameter into a slot (docs/ownership.md section 11 example 3: `moveTwice`). On the JVM
// `m[0]` and `m[1]` are then one object.
public final class OwnMoveRowTwice {
    static void moveTwice(int[][] m) { int[] t = new int[4]; m[0] = t; m[1] = t; }
}

final class OwnMoveRowTwiceDriver {
    static void run() {
        int[][] m = new int[2][1];
        OwnMoveRowTwice.moveTwice(m);
        m[0][0] = 3;
        if (m[1][0] != 3) { throw new IllegalStateException("not shared"); }
    }
}
