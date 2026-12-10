// achates-fixture
// source: ownership-rule
// feature: OwnAmbigParamTernary
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership;

// `c ? a : b` is the path (P(0)) on one arm and (P(1)) on the other, and the join leaves a local with two paths, used by the
// write. The model would have to know which parameter to update (docs/ownership.md section 6, `merge-paths`: PLAN section 7).
// The field form of this entry (`this.w`) is `OwnAmbigTernary`, M4's.
public final class OwnAmbigParamTernary {
    static void pick(int[] a, int[] b, boolean c) { int[] t = c ? a : b; t[0] = 1; }
}
