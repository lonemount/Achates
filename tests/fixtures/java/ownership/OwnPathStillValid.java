// achates-fixture
// source: ownership-rule
// feature: OwnPathStillValid
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths

package ownership;

// A path stays usable while the slots on it and the locals in its expressions are as they were (docs/ownership.md section 4).
// `otherSlot`: the constants 0 and 1 are two slots, so the move into `m[1]` covers nothing that `t` goes through. `deadPath`:
// the move does end `t`'s path, but `t` is not used again, and the rule is on uses. `scalarWrite`: a write to a scalar element
// changes no object's identity, so it never ends a path. section 11 example 4 (the accepts).
public final class OwnPathStillValid {
    static void otherSlot(int[][] m) { int[] t = m[0]; m[1] = new int[2]; t[0] = 1; }
    static void deadPath(int[][] m) { int[] t = m[0]; t[0] = 1; m[0] = new int[2]; }
    static void scalarWrite(int[][] m) { int[] t = m[0]; m[0][1] = 5; t[0] = 1; }
}
