// achates-fixture
// source: ownership-rule
// feature: OwnStaleMayEqual
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// Two slots that may be one: `m[i]` and `m[j]` may equal each other (only two different constants are known to differ), so the
// move into `m[j]` covers the path of `t` and ends it (docs/ownership.md section 4, "Covering").
public final class OwnStaleMayEqual {
    static void mayEqual(int[][] m, int i, int j) { int[] t = m[i]; m[j] = new int[2]; t[0] = 1; }
}
