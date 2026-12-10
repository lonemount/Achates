// achates-fixture
// source: ownership-rule
// feature: OwnStaleRowMove
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file: a path ended by a store into a slot on it.
fun stale(m: Array<IntArray>) {
    val t = m[0]
    m[0] = IntArray(2)
    t[0] = 1
}
