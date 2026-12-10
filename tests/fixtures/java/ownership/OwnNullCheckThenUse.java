// achates-fixture
// source: ownership-rule
// feature: OwnNullCheckThenUse
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params

package ownership;

// A parameter tested against null first: the `nullcmp` of a `Ref` binding is a test that the model keeps and the checker needs
// nothing for; the arm in which the parameter is null is analysed as it stands (docs/ownership.md section 6, `nonnull-params`,
// and section 11 example 7: `nt`). Every execution that satisfies the assumptions takes the arm that indexes.
public final class OwnNullCheckThenUse {
    static int nt(int[] a) {
        if (a == null) { return 0; }
        return a[0];
    }
    static int ntElse(int[] a) { return a != null ? a[0] : -1; }
    static void guardedWrite(int[] a, int x) {
        if (a != null) { a[0] = x; }
    }
}
