// achates-fixture
// source: ownership-rule
// feature: OwnSummaryMutualWrite
// compilers: kotlinc
// milestone: M4
// covers: rule:summaries, rule:call-sites
// method: evenPair
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: oddPair
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: callEvenSame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnSummaryMutualWriteDriver#run

package ownership

// Twin of the Java file: mutual recursion where only one member writes. The two form one strongly connected component whose
// summaries both hold the write `oddPair` makes, so `evenPair(a, a, 3)` passes one array twice to a writer of the first (`oddPair` stores `b[0] + 1`, so the shared array changes).
fun evenPair(a: IntArray, b: IntArray, n: Int) {
    if (n <= 0) {
        return
    }
    oddPair(a, b, n - 1)
}

fun oddPair(a: IntArray, b: IntArray, n: Int) {
    if (n <= 0) {
        return
    }
    a[0] = b[0] + 1
    evenPair(a, b, n - 1)
}

fun callEvenSame(a: IntArray) {
    evenPair(a, a, 3)
}

object OwnSummaryMutualWriteDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        a[0] = 4
        callEvenSame(a)
        if (a[0] != 5) throw IllegalStateException("callEvenSame")
    }
}
