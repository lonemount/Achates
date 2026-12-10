// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullUse
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:null-elements
// method: may
// method: testedFirst
// bound: n in -3..40

package ownership;

// A local that may be null (`Null` joined with a path, binding `M(p)`) is admitted at the two null refinements (docs/ownership.md section 4,
// "The two null refinements"; section 5.0): `may` reaches `t[0]` through the `check.nonnull` that refines `t` to `Ref(P(0))`, and the null case throws; `testedFirst` tests `t` first.
public final class OwnMaybeNullUse {
    static int may(int[] a, boolean c) { int[] t = c ? a : null; return t[0]; }
    static int testedFirst(int n) {
        int[] t = null;
        if (n > 0) { t = new int[n]; }
        return t == null ? 0 : t[0];
    }
}
