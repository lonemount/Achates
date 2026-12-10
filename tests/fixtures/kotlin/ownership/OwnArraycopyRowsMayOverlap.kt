// achates-fixture
// source: ownership-rule
// feature: OwnArraycopyRowsMayOverlap
// compilers: kotlinc
// milestone: M6
// covers: rule:call-sites
// method: rowsVar([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArraycopyRowsMayOverlapDriver#run
// method: rowsLocal([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArraycopyRowsMayOverlapDriver#run
// method: rowsConst([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: twoParams([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership

// Twin of the Java file. A direct `System.arraycopy` between two different paths of one parameter is `ALIAS_ARGS` (docs/ownership.md
// 5.2: "Paths that may overlap without being equal"): `rowsVar` copies row `i` into row `j` of `m`, shifted by one, and `rowsLocal`
// does the same through two locals. `rowsConst` (two constant slots) and `twoParams` (two parameters, the `disjoint` word) are
// accepted. The witness makes the two paths one object through the indices (`i == j`) over a `m` that is a forest at the method's
// entry, and the shift makes the shared row differ at return. Neither reject holds an equal-path copy or calls a method that does.
fun rowsVar(m: Array<IntArray>, i: Int, j: Int, n: Int) {
    System.arraycopy(m[i], 0, m[j], 1, n)
}

fun rowsLocal(m: Array<IntArray>, i: Int, j: Int, n: Int) {
    val s = m[i]
    val d = m[j]
    System.arraycopy(s, 0, d, 1, n)
}

fun rowsConst(m: Array<IntArray>, n: Int) {
    System.arraycopy(m[0], 0, m[1], 1, n)
}

fun twoParams(a: IntArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 1, n)
}

object OwnArraycopyRowsMayOverlapDriver {
    @JvmStatic
    fun run() {
        val m = arrayOf(intArrayOf(1, 2, 3, 4), intArrayOf(5, 6, 7, 8))
        rowsVar(m, 1, 1, 3)
        if (m[1][0] != 5 || m[1][1] != 5 || m[1][2] != 6 || m[1][3] != 7) throw IllegalStateException("rowsVar")
        if (m[0][0] != 1 || m[0][1] != 2 || m[0][2] != 3 || m[0][3] != 4) throw IllegalStateException("rowsVar other row")
        val k = arrayOf(intArrayOf(1, 2, 3, 4), intArrayOf(5, 6, 7, 8))
        rowsLocal(k, 0, 0, 3)
        if (k[0][0] != 1 || k[0][1] != 1 || k[0][2] != 2 || k[0][3] != 3) throw IllegalStateException("rowsLocal")
        if (k[1][0] != 5 || k[1][1] != 6 || k[1][2] != 7 || k[1][3] != 8) throw IllegalStateException("rowsLocal other row")
    }
}
