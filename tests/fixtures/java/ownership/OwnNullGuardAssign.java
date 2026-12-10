// achates-fixture
// source: ownership-rule
// feature: OwnNullGuardAssign
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership;

// The defensive pattern is refused: the arm in which `a` is null is analysed as it stands, though no execution that satisfies the
// assumptions takes it, so `a = new int[1]` there meets the parameter's own path at the join: two paths, and the read uses
// the local (docs/ownership.md section 12, second choice). The reason is the merge, not nullness: the code is
// AMBIGUOUS_PATH.
public final class OwnNullGuardAssign {
    static int guardAssign(int[] a) {
        if (a == null) { a = new int[1]; }
        return a[0];
    }
}
