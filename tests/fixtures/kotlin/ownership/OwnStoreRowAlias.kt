// achates-fixture
// source: ownership-rule
// feature: OwnStoreRowAlias
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreRowAliasDriver#run
// covers: rule:params-borrowed

package ownership

// Twin of the Java file: `m[0] = m[1]`, and the same through a local.
fun rowAlias(m: Array<IntArray>) {
    m[0] = m[1]
}

fun rowAliasLocal(m: Array<IntArray>, i: Int, j: Int) {
    val t = m[j]
    m[i] = t
}

object OwnStoreRowAliasDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(3), IntArray(3))
        rowAlias(m)
        m[1][0] = 5
        val n = arrayOf(IntArray(3), IntArray(3))
        rowAliasLocal(n, 0, 1)
        n[1][1] = 9
    }
}
