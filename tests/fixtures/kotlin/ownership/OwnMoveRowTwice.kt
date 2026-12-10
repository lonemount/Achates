// achates-fixture
// source: ownership-rule
// feature: OwnMoveRowTwice
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnMoveRowTwiceDriver#run
// covers: rule:fresh-allocations

package ownership

// Twin of the Java file: a fresh array stored into two slots.
fun moveTwice(m: Array<IntArray>) {
    val t = IntArray(4)
    m[0] = t
    m[1] = t
}

object OwnMoveRowTwiceDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(1), IntArray(1))
        moveTwice(m)
        m[0][0] = 3
        if (m[1][0] != 3) throw IllegalStateException("not shared")
    }
}
