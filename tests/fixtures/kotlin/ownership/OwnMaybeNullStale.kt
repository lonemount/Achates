// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullStale
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:nonnull-params, rule:access-paths

package ownership

// Twin of the Java file (M6-T1e): the test of a stale maybe-null local is `AMBIGUOUS_PATH` and refines nothing (docs/ownership.md section 4). In `staleTest` the
// index `i` is read after the increment, so that kotlinc keeps the assignment; in `prev` the local `p` holds the previous run's array when the loop meets `IntArray(1)` again.
fun staleTest(m: Array<IntArray>, i0: Int, c: Boolean): Int {
    var i = i0
    val t = if (c) m[i] else null
    i++
    return if (t != null) i else 0
}

fun prev(n: Int): Int {
    var p: IntArray? = null
    var s = 0
    var i = 0
    while (i < n) {
        val t = IntArray(1)
        if (p != null) {
            s++
        }
        p = t
        i++
    }
    return s
}
