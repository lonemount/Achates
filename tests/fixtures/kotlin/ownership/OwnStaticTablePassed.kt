// achates-fixture
// source: ownership-rule
// feature: OwnStaticTablePassed
// compilers: kotlinc
// milestone: M5
// covers: rule:statics
// method: passRead()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passRow(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passScaled()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passWrite()V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticTablePassedDriver#run
// method: passRowWrite(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticTablePassedDriver#run

package ownership

// Twin of the Java file: a table or a row passed to a callee that reads it (accepted, also when the callee reads the scalar constant `K`)
// and to a callee that writes it (`STATIC_ARRAY_WRITE` at the call). The helpers are `private`, so kotlinc writes no parameter check.
private val T = intArrayOf(2, 3, 5, 7)

private val M = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4))

private val K: Int = T.size - 1

private fun sumOf(a: IntArray): Int {
    var s = 0
    for (i in 0 until a.size) {
        s += a[i]
    }
    return s
}

private fun scaled(a: IntArray): Int = sumOf(a) * K

private fun fill(a: IntArray, v: Int) {
    for (i in 0 until a.size) {
        a[i] = v
    }
}

fun passRead(): Int = sumOf(T)

fun passRow(i: Int): Int = sumOf(M[i])

fun passScaled(): Int = scaled(T)

fun passWrite() {
    fill(T, 9)
}

fun passRowWrite(i: Int) {
    fill(M[i], 9)
}

object OwnStaticTablePassedDriver {
    @JvmStatic
    fun run() {
        passWrite()
        passRowWrite(1)
    }
}
