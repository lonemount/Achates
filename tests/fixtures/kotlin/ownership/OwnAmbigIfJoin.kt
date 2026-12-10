// achates-fixture
// source: ownership-rule
// feature: OwnAmbigIfJoin
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership

// Twin of the Java file: two paths assigned in the arms of an `if` and used after it.
fun ifJoin(a: IntArray, b: IntArray, c: Boolean) {
    val t: IntArray
    if (c) {
        t = a
    } else {
        t = b
    }
    t[0] = 1
}
