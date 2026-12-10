// achates-fixture
// source: ownership-rule
// feature: OwnExternalArraycopyAlias
// compilers: kotlinc
// milestone: M5
// covers: rule:call-sites
// method: shiftUp([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: shiftDown([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: samePos([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowShift([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowVar([[III)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowLocal([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: freshShift(II)[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: freshRead(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: move([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callDisjoint([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callTwoRows([[II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: callSame([II)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnExternalArraycopyAliasDriver#run
// method: callRows([[IIII)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnExternalArraycopyAliasDriver#run

package ownership

// Twin of the Java file. `System.arraycopy` with one array as source and destination is allowed when the two bindings are the same
// path (docs/ownership.md 5.2, "The equal-path arraycopy exception"): a parameter (`shiftUp`, `shiftDown`, `samePos`), a row of one
// (`rowShift`, `rowVar`, `rowLocal`) and a fresh array (`freshShift`, `freshRead`). The exception is for the JDK row alone: `move` has
// the ordinary summary of 5.1, so passing one array for both parameters (`callSame`), or two rows that may be one (`callRows`), is
// `ALIAS_ARGS`; two parameters (`callDisjoint`) and two different constant slots (`callTwoRows`) are accepted.
fun shiftUp(a: IntArray, n: Int) {
    System.arraycopy(a, 0, a, 1, n)
}

fun shiftDown(a: IntArray, n: Int) {
    System.arraycopy(a, 1, a, 0, n)
}

fun samePos(a: IntArray, n: Int) {
    System.arraycopy(a, 2, a, 2, n)
}

fun rowShift(m: Array<IntArray>, n: Int) {
    System.arraycopy(m[0], 0, m[0], 1, n)
}

fun rowVar(m: Array<IntArray>, i: Int, n: Int) {
    System.arraycopy(m[i], 1, m[i], 0, n)
}

fun rowLocal(m: Array<IntArray>, n: Int) {
    val r = m[1]
    System.arraycopy(r, 0, r, 2, n)
}

fun freshShift(a: Int, b: Int): IntArray {
    val t = IntArray(4)
    t[0] = a
    t[1] = b
    System.arraycopy(t, 0, t, 1, 3)
    return t
}

fun freshRead(a: Int, b: Int): Int {
    val t = IntArray(4)
    t[0] = a
    t[1] = b
    System.arraycopy(t, 0, t, 1, 3)
    return t[1] * 3 + t[2]
}

fun move(a: IntArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 1, n)
}

fun callDisjoint(a: IntArray, b: IntArray, n: Int) {
    move(a, b, n)
}

fun callTwoRows(m: Array<IntArray>, n: Int) {
    move(m[0], m[1], n)
}

fun callSame(a: IntArray, n: Int) {
    move(a, a, n)
}

fun callRows(m: Array<IntArray>, i: Int, j: Int, n: Int) {
    move(m[i], m[j], n)
}

object OwnExternalArraycopyAliasDriver {
    @JvmStatic
    fun run() {
        val a = intArrayOf(1, 2, 3, 4)
        callSame(a, 2)
        if (a[0] != 1 || a[1] != 1 || a[2] != 2 || a[3] != 4) throw IllegalStateException("callSame")
        val m = arrayOf(intArrayOf(5, 6, 7, 8), intArrayOf(9, 10, 11, 12))
        callRows(m, 1, 1, 3)
        if (m[1][0] != 9 || m[1][1] != 9 || m[1][2] != 10 || m[1][3] != 11) throw IllegalStateException("callRows")
        if (m[0][1] != 6) throw IllegalStateException("callRows other row")
    }
}
