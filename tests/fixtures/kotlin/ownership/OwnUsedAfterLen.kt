// achates-fixture
// source: ownership-rule
// feature: OwnUsedAfterLen
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths, rule:merge-paths

package ownership

// Twin of the Java file: after the join `x` has two paths, and `x.size` is a use of it.
fun usedAfter(m: Array<IntArray>, a: IntArray, b: IntArray, c: Int): Int {
    var x = a
    val t: IntArray
    if ((c and 1) == 0) {
        t = m[x.size and 1]
    } else {
        x = b
        t = m[x.size and 1]
    }
    t[0] = 7
    return x.size
}
