// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: FreshShared
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:call-sites
// method: fresh([[I[[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: FreshSharedDriver#fresh
// method: freshCallee([[I[[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: FreshSharedDriver#freshCallee
// method: freshDeep([[[I[[[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: FreshSharedDriver#freshDeep
// method: freshGuilty([[I[[II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: FreshSharedDriver#freshGuilty

package probe;

// F3 (round 2): the witness passes one matrix for m and n; the activation moves a fresh row into it (m[0] = new int[] {1}, a move that
// call-sites accepts) and takes the innocent path add(m[0], n[0]), accepted under the method's own disjoint(m, n). The overlap at that
// call is the fresh row, reached through m and n only because the witness made m and n one object: it is the witness's sharing, as in
// F1, and no activation-made overlap, so the evidence must fail. The fresh row is created after the activation's entry, so it is in no
// entry snapshot. freshCallee moves the row in a callee, freshDeep one level down (c[0][0] of one int[][][] passed twice).
// Control (must pass): freshGuilty takes the rejected path add(m[0], m[0]) on two distinct matrices. Not pinned: an activation that
// the witness enters with shared arguments and that then makes an overlap of its own; refusing it check (5) is a sound repair too.
public final class FreshShared {
    static void add(int[] a, int[] b) { a[0] = a[0] + b[0]; }
    static void put(int[][] m) { m[0] = new int[] {1}; }
    static void fresh(int[][] m, int[][] n, int k) { m[0] = new int[] {1}; if (k == 0) add(m[0], m[0]); else add(m[0], n[0]); }
    static void freshCallee(int[][] m, int[][] n, int k) { put(m); if (k == 0) add(m[0], m[0]); else add(m[0], n[0]); }
    static void freshDeep(int[][][] c, int[][][] d, int k) { c[0][0] = new int[] {1}; if (k == 0) add(c[0][0], c[0][0]); else add(c[0][0], d[0][0]); }
    static void freshGuilty(int[][] m, int[][] n, int k) { m[0] = new int[] {1}; if (k == 0) add(m[0], m[0]); else add(m[0], n[0]); }
}
final class FreshSharedDriver {
    static void fresh() { int[][] r = {{3}, {4}}; FreshShared.fresh(r, r, 1); }
    static void freshCallee() { int[][] r = {{3}, {4}}; FreshShared.freshCallee(r, r, 1); }
    static void freshDeep() { int[][][] c = {{{3}}, {{4}}}; FreshShared.freshDeep(c, c, 1); }
    static void freshGuilty() { FreshShared.freshGuilty(new int[][] {{3}}, new int[][] {{4}}, 0); }
}
