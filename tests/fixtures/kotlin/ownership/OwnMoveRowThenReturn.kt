// achates-fixture
// source: ownership-rule
// feature: OwnMoveRowThenReturn
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnMoveRowThenReturnDriver#run
// covers: rule:fresh-allocations

package ownership

// Twin of the Java file: a fresh array moved into a parameter's slot and then returned.
fun moveThenReturn(m: Array<IntArray>): IntArray {
    val t = IntArray(4)
    m[0] = t
    return t
}

object OwnMoveRowThenReturnDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(1), IntArray(1))
        val r = moveThenReturn(m)
        r[0] = 3
        if (m[0][0] != 3) throw IllegalStateException("not shared")
    }
}
