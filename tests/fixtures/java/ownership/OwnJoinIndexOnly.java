// achates-fixture
// source: ownership-rule
// feature: OwnJoinIndexOnly
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership;

// The arms differ in the condition only, not in the path: `c ? m[i] : m[i]` is (P(0), load i) on both arms, one path, as a tree.
// (`c ? m[0] : m[1]` is two paths and `OwnAmbigIndexTernary`'s reject; docs/ownership.md section 6, `merge-paths`.)
public final class OwnJoinIndexOnly {
    static void sameIndex(int[][] m, int i, boolean c) { int[] t = c ? m[i] : m[i]; t[0] = 1; }
}
