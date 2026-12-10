// achates-fixture
// source: ownership-rule
// feature: OwnIndexLenRow
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file: the length of a row in an index.
fun lenRow(m: Array<IntArray>, n: Array<IntArray>) {
    val t = m[0]
    val u = n[t.size and 1]
    u[0] = 1
}
