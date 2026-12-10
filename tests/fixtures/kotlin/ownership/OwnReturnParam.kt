// achates-fixture
// source: ownership-rule
// feature: OwnReturnParam
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnParamDriver#run
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: the result is the argument itself.
fun retParam(a: IntArray): IntArray = a

object OwnReturnParamDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val r = retParam(a)
        r[0] = 4
        if (a[0] != 4) throw IllegalStateException("not shared")
    }
}
