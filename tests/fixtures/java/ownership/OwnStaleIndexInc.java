// achates-fixture
// source: ownership-rule
// feature: OwnStaleIndexInc
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// A path ended by an assignment to a local that its index reads (docs/ownership.md section 4, event 1; section 11 example 4:
// `idx`). v1 does not carry the old value of `i`, so `t = m[i]; i++; t[0] = 1` is refused though the JVM's `t` is fine.
public final class OwnStaleIndexInc {
    static void idx(int[][] m, int i) { int[] t = m[i]; i++; t[0] = 1; }
}
