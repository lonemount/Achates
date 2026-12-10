// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyRows
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowToRow
// method: rowToRowTwice
// method: rowToFresh
// bound: n in -3..40
// method: freshToRow
// bound: n in -3..40
// method: viaWrapperConstRows
// method: shiftInto
// method: copyRefs
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: viaWrapperRowsOfParams
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: JdkArraycopyRowsDriver#run
// covers: rule:call-sites

package spec

// Twin of the Java file: `System.arraycopy` over the rows of an `Array<IntArray>` (docs/ir-spec.md 7.2 E2 item 3; docs/ownership.md
// 5.1 rule 3 and 5.2). Rows 0 and 1 are different slots (accepted); the wrapper called with `m[i]` and `m[j]` is `ALIAS_ARGS`, the
// witness calls it with `i == j` over a forest (one row passed twice); the copy of the outer array has `[[I` operands, which E2 does not link.
fun shiftInto(s: IntArray, d: IntArray, n: Int) {
    System.arraycopy(s, 0, d, 1, n)
}

fun rowToRow(m: Array<IntArray>, n: Int) {
    System.arraycopy(m[0], 0, m[1], 0, n)
}

fun rowToRowTwice(m: Array<IntArray>, n: Int) {
    System.arraycopy(m[0], 0, m[1], 0, n)
    System.arraycopy(m[1], 1, m[2], 0, n)
}

fun rowToFresh(m: Array<IntArray>, n: Int) {
    val t = IntArray(n)
    System.arraycopy(m[0], 0, t, 0, n)
    m[1][0] = t.size
}

fun freshToRow(m: Array<IntArray>, n: Int) {
    val t = IntArray(n)
    for (i in 0 until n) {
        t[i] = i + 5
    }
    System.arraycopy(t, 0, m[0], 0, n)
}

fun viaWrapperConstRows(m: Array<IntArray>, n: Int) {
    shiftInto(m[0], m[1], n)
}

fun viaWrapperRowsOfParams(m: Array<IntArray>, i: Int, j: Int, n: Int) {
    shiftInto(m[i], m[j], n)
}

fun copyRefs(a: Array<IntArray>, b: Array<IntArray>, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

object JdkArraycopyRowsDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(IntArray(4), intArrayOf(1, 2, 3, 4))
        viaWrapperRowsOfParams(m, 1, 1, 3)
        if (m[1][1] != 1 || m[1][3] != 3) {
            throw IllegalStateException("viaWrapperRowsOfParams")
        }
    }
}
