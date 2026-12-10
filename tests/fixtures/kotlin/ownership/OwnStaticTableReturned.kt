// achates-fixture
// source: ownership-rule
// feature: OwnStaticTableReturned
// compilers: kotlinc
// milestone: M5
// covers: rule:statics
// method: table()[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: row(I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: rowViaLocal(I)[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnStaticTableReturnedDriver#run
// method: copy()[I
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowCopy(I)[I
// verdict: ACCEPT
// evidence: diff+monitor

package ownership

// Twin of the Java file: a static-derived array returned (the table, a row, a row through a local) is `ALIAS_RETURN`; a fresh array
// that copies the scalar values is accepted.
private val T = intArrayOf(2, 3, 5, 7)

private val M = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4), intArrayOf(5, 6))

fun table(): IntArray = T

fun row(i: Int): IntArray = M[i]

fun rowViaLocal(i: Int): IntArray {
    val r = M[i]
    return r
}

fun copy(): IntArray {
    val c = IntArray(T.size)
    for (i in 0 until c.size) {
        c[i] = T[i]
    }
    return c
}

fun rowCopy(i: Int): IntArray {
    val r = M[i]
    val c = IntArray(r.size)
    for (j in 0 until c.size) {
        c[j] = r[j]
    }
    return c
}

object OwnStaticTableReturnedDriver {
    @JvmStatic
    fun run() {
        table()
        row(1)
        rowViaLocal(2)
    }
}
