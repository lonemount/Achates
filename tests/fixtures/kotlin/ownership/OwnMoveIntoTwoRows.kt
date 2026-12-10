// achates-fixture
// source: ownership-rule
// feature: OwnMoveIntoTwoRows
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveIntoTwoRowsDriver#run
// covers: rule:fresh-allocations

package ownership

// Twin of the Java file: one fresh row stored in a slot of each of two parameters' arrays.
fun moveBoth(m: Array<IntArray>, n: Array<IntArray>) {
    val t = IntArray(4)
    m[0] = t
    n[0] = t
}

object OwnMoveIntoTwoRowsDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(1))
        val n = arrayOf(IntArray(1))
        moveBoth(m, n)
        m[0][0] = 3
        if (n[0][0] != 3) throw IllegalStateException("not shared")
    }
}
