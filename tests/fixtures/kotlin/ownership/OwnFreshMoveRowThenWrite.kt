// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveRowThenWrite
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:access-paths
// method: moveThenWrite
// method: moveThenFill
// bound: k in -3..40
// method: writeThenMove
// method: moveThenReadBack

package ownership

// Twin of the Java file: a fresh row moved into a slot, then written through the local, which now names the slot.
fun moveThenWrite(m: Array<IntArray>) {
    val t = IntArray(4)
    m[0] = t
    t[0] = 1
}

fun moveThenFill(m: Array<IntArray>, i: Int, k: Int) {
    val t = IntArray(k)
    m[i] = t
    var j = 0
    while (j < t.size) {
        t[j] = j + 1
        j++
    }
}

fun writeThenMove(m: Array<IntArray>, i: Int) {
    val t = IntArray(4)
    t[1] = 5
    m[i] = t
}

fun moveThenReadBack(m: Array<IntArray>, i: Int): Int {
    val t = IntArray(3)
    m[i] = t
    t[2] = 8
    return m[i][2]
}
