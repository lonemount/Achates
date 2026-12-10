// achates-fixture
// source: ownership-rule
// feature: OwnFreshMoveIntoRow
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: put
// bound: k in -3..40
// method: putTwo
// bound: k in -3..40

package ownership

// Twin of the Java file: a fresh row moved into a slot of a parameter's array.
fun put(m: Array<IntArray>, i: Int, k: Int) {
    m[i] = IntArray(k)
}

fun putTwo(m: Array<IntArray>, k: Int) {
    m[0] = IntArray(k)
    m[1] = IntArray(k + 1)
}
