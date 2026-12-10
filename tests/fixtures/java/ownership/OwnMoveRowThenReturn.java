// achates-fixture
// source: ownership-rule
// feature: OwnMoveRowThenReturn
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnMoveRowThenReturnDriver#run
// covers: rule:fresh-allocations

package ownership;

// A fresh array moved into a parameter's slot and then returned: after the move `t` names the slot, so `return t` returns a
// row of the parameter (docs/ownership.md section 11 example 3: `moveThenReturn`). Without the move the return would be
// `OwnFreshReturn`'s accept.
public final class OwnMoveRowThenReturn {
    static int[] moveThenReturn(int[][] m) { int[] t = new int[4]; m[0] = t; return t; }
}

final class OwnMoveRowThenReturnDriver {
    static void run() {
        int[][] m = new int[2][1];
        int[] r = OwnMoveRowThenReturn.moveThenReturn(m);
        r[0] = 3;
        if (m[0][0] != 3) { throw new IllegalStateException("not shared"); }
    }
}
