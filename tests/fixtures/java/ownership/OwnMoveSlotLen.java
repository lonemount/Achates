// achates-fixture
// source: ownership-rule
// feature: OwnMoveSlotLen
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// The slot's index reads the length of the array that moves: `m[t.length & 1] = t` rewrites `t`'s binding to a path that mentions
// `t` itself, so the bindings the move rewrites are stale and `t[0] = 1` is a use of one (docs/ownership.md section 5, the move
// row; section 11 example 9: `moveSlotLen`).
public final class OwnMoveSlotLen {
    static void moveSlotLen(int[][] m) { int[] t = new int[2]; m[t.length & 1] = t; t[0] = 1; }
}
