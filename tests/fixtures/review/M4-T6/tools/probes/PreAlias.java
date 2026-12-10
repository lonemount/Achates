// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: PreAlias
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:call-sites
// method: either([I[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: PreAliasDriver#either
// method: rows([[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: PreAliasDriver#rows
// method: guilty([I[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: PreAliasDriver#guilty
// method: made([I[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: PreAliasDriver#made

package probe;

// F1: each judged method is rejected for ALIAS_ARGS by its k == 0 path (one array passed twice to a writer); the witnesses of either
// and rows take the other path, whose call passes two different parameters (or two different rows) and is accepted by
// call-sites under the method's own entry conditions (disjoint(p, q), a tree below each parameter). The overlap at that call is the
// one the witness made before the activation: the rejected pattern is not shown (PLAN 9.4), so the evidence must fail. guilty takes
// the rejected path on distinct arrays (pass); made aliases the rows itself inside the activation, then takes the innocent call (pass).
public final class PreAlias {
    static void add(int[] a, int[] b) { a[0] = a[0] + b[0]; }
    static void either(int[] a, int[] b, int k) { if (k == 0) add(a, a); else add(a, b); }
    static void rows(int[][] m, int k) { if (k == 0) add(m[0], m[0]); else add(m[0], m[1]); }
    static void guilty(int[] a, int[] b, int k) { if (k == 0) add(a, a); else add(a, b); }
    static void made(int[] a, int[] b, int k) { if (k == 0) add(a, a); else { int[][] m = {a, b}; m[1] = m[0]; add(m[0], m[1]); } }
}
final class PreAliasDriver {
    static void either() { int[] x = {3}; PreAlias.either(x, x, 1); }
    static void rows() { int[] r = {3}; PreAlias.rows(new int[][] {r, r}, 1); }
    static void guilty() { PreAlias.guilty(new int[] {3}, new int[] {4}, 0); }
    static void made() { PreAlias.made(new int[] {3}, new int[] {4}, 1); }
}
