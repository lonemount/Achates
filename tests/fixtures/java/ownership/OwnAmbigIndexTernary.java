// achates-fixture
// source: ownership-rule
// feature: OwnAmbigIndexTernary
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership;

// Two paths that differ only in an index: `c ? m[0] : m[1]` is (P(0), 0) and (P(0), 1), two paths (docs/ownership.md section 6,
// `merge-paths`: v1 has no phi for the index). The accept side of this rule is `OwnJoinIndexOnly`, where both arms use the same
// expression.
public final class OwnAmbigIndexTernary {
    static void idxTernary(int[][] m, boolean c) { int[] t = c ? m[0] : m[1]; t[0] = 1; }
}
