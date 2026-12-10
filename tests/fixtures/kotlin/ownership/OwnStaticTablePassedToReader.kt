// achates-fixture
// source: ownership-rule
// feature: OwnStaticTablePassedToReader
// compilers: kotlinc
// milestone: M5
// covers: rule:statics
// method: passClean([I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passSame([I)I
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnStaticTablePassedToReaderDriver#run
// method: passOther([I)I
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnStaticTablePassedToReaderDriver#run

package ownership

// Twin of the Java file: a table passed to a callee whose call closure reads a reference-valued static (`mixT` reads T, `mixM` reads
// the other table M) is `ALIAS_ARGS` (docs/ownership.md section 6, `statics`); `mix` reads no static and the call is accepted.
// Each callee writes its parameter `w`, and the witness passes the table itself as `w`, so check (5) sees one array under two
// arguments whose cell differs at return. The helpers are `private`, so kotlinc writes no parameter check.
private val T = intArrayOf(2, 3, 5, 7)

private val M = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4))

private fun mix(a: IntArray, w: IntArray): Int {
    w[0] = a[0] + 1
    return w[0]
}

private fun mixT(a: IntArray, w: IntArray): Int {
    w[0] = a[0] + T[1]
    return w[0]
}

private fun mixM(a: IntArray, w: IntArray): Int {
    w[0] = a[0] + M[1][0]
    return w[0]
}

fun passClean(w: IntArray): Int = mix(T, w)

fun passSame(w: IntArray): Int = mixT(T, w)

fun passOther(w: IntArray): Int = mixM(T, w)

object OwnStaticTablePassedToReaderDriver {
    @JvmStatic
    fun run() {
        passSame(T)
        passOther(T)
    }
}
