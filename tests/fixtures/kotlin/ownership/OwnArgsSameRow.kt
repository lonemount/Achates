// achates-fixture
// source: ownership-rule
// feature: OwnArgsSameRow
// compilers: kotlinc
// milestone: M4
// covers: rule:call-sites
// method: mix
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowsDiffer
// verdict: ACCEPT
// evidence: diff+monitor
// method: sameRow
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameRowDriver#run
// method: sameRowVar
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameRowDriver#run

package ownership

// Twin of the Java file: `mix(m[0], m[0])` is one row under two names (`mix` changes a row passed twice, as a swap would not); `m[0]` and `m[1]` are two slots; `m[i]` and `m[j]` may be one.
fun mix(a: IntArray, b: IntArray) {
    val t = a[0]
    a[0] = b[0] + 1
    b[0] = t + 2
}

fun rowsDiffer(m: Array<IntArray>) {
    mix(m[0], m[1])
}

fun sameRow(m: Array<IntArray>) {
    mix(m[0], m[0])
}

fun sameRowVar(m: Array<IntArray>, i: Int, j: Int) {
    mix(m[i], m[j])
}

object OwnArgsSameRowDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(3), IntArray(3))
        m[0][0] = 4
        sameRow(m)
        if (m[0][0] != 6) throw IllegalStateException("sameRow")
        sameRowVar(m, 1, 1)
        if (m[1][0] != 2) throw IllegalStateException("sameRowVar")
    }
}
