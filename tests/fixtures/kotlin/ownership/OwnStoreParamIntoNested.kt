// achates-fixture
// source: ownership-rule
// feature: OwnStoreParamIntoNested
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreParamIntoNestedDriver#run
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: `m[0] = a` puts the argument of `a` into a slot of `m`.
fun storeParam(m: Array<IntArray>, a: IntArray) {
    m[0] = a
}

object OwnStoreParamIntoNestedDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(3), IntArray(3))
        val a = IntArray(3)
        storeParam(m, a)
        a[0] = 7
        if (m[0][0] != 7) throw IllegalStateException("not shared")
    }
}
