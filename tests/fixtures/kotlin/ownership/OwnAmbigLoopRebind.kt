// achates-fixture
// source: ownership-rule
// feature: OwnAmbigLoopRebind
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership

// Twin of the Java file: a reference rebound to another path inside a loop.
fun loopRebind(a: IntArray, b: IntArray, n: Int) {
    var t = a
    var i = 0
    while (i < n) {
        t[0]++
        t = b
        i++
    }
}
