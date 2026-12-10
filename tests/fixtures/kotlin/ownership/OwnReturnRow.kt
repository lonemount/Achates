// achates-fixture
// source: ownership-rule
// feature: OwnReturnRow
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnRowDriver#run
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: the result is a row of a parameter.
fun retRow(m: Array<IntArray>): IntArray = m[0]

fun retRowAt(m: Array<IntArray>, i: Int): IntArray = m[i]

object OwnReturnRowDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(3), IntArray(3))
        val r = retRow(m)
        r[0] = 4
        val s = retRowAt(m, 1)
        s[1] = 6
    }
}
