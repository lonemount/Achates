// achates-fixture
// source: ownership-rule
// feature: OwnReturnLocalAlias
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnLocalAliasDriver#run
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: a local bound to a parameter's array or to a row of it is a reborrow, and returning it returns the
// parameter's own tree.
fun viaCopy(a: IntArray): IntArray {
    val t = a
    t[0] = 1
    return t
}

fun viaRow(m: Array<IntArray>, i: Int): IntArray {
    val r = m[i]
    r[0] = 1
    return r
}

object OwnReturnLocalAliasDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(2)
        val r = viaCopy(a)
        r[1] = 3
        val m = arrayOf(IntArray(2), IntArray(2))
        val s = viaRow(m, 1)
        s[1] = 3
    }
}
