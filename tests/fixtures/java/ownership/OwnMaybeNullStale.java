// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullStale
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:nonnull-params, rule:access-paths

package ownership;

// A null test refines only a binding that can be used (docs/ownership.md section 4, "The two null refinements": "A stale or multiple-path binding at these two
// tests reports AMBIGUOUS_PATH and refines nothing"; M6-T1e). `staleTest`: `t` is the row `m[i]` or `null`, `M((P(0), [i]))`; `i++` assigns a local that the path
// reads (event 1), so `t` is stale at the test. `prev`: in the loop `p` holds the object that the previous run of `new int[1]` made, and the new run of that
// statement (event 3) ends the old object's root, so the test of `p` is of a stale `M((A(s)))`.
public final class OwnMaybeNullStale {
    static int staleTest(int[][] m, int i, boolean c) {
        int[] t = c ? m[i] : null;
        i++;
        if (t != null) { return 1; }
        return 0;
    }
    static int prev(int n) {
        int[] p = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[1];
            if (p != null) { s++; }
            p = t;
        }
        return s;
    }
}
