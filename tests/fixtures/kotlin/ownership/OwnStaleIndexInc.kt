// achates-fixture
// source: ownership-rule
// feature: OwnStaleIndexInc
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership

// Twin of the Java file: a path ended by an assignment to a local that its index reads. A Kotlin parameter cannot be assigned, so
// the index is a local copy.
fun idx(m: Array<IntArray>, i: Int) {
    var k = i
    val t = m[k]
    k++
    t[0] = 1
}
