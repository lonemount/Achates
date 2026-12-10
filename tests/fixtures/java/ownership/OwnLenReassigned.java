// achates-fixture
// source: ownership-rule
// feature: OwnLenReassigned
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// `a` is a parameter's own array, so `t = m[a.length & 1]` has a path; then `a` is assigned, which ends it (docs/ownership.md
// section 4, event 1: the assignment to a local that the path's expression mentions; section 11 example 9: `lenReassigned`).
public final class OwnLenReassigned {
    static void lenReassigned(int[][] m, int[] a, int[] b) { int[] t = m[a.length & 1]; a = b; t[0] = 1; }
}
