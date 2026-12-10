// achates-fixture
// source: ownership-rule
// feature: OwnIndexLenRow
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// The length of a row in an index: `t` is a row of `m`, not a parameter's own array, so `n[t.length & 1]` makes a path that
// starts stale (docs/ownership.md section 4, "Index expressions"; section 11 example 9: `lenRow`). The meaning of the index
// would depend on what `t` holds, which no statement of the method names.
public final class OwnIndexLenRow {
    static void lenRow(int[][] m, int[][] n) { int[] t = m[0]; int[] u = n[t.length & 1]; u[0] = 1; }
}
