// achates-fixture
// source: ownership-rule
// feature: OwnSummaryTransitive
// compilers: kotlinc
// milestone: M4
// covers: rule:summaries, rule:call-sites
// method: copy
// verdict: ACCEPT
// evidence: diff+monitor
// method: wrapCopy
// verdict: ACCEPT
// evidence: diff+monitor
// method: callWrapSame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnSummaryTransitiveDriver#run

package ownership

// Twin of the Java file: `wrapCopy` has no write of its own, but its summary holds the write that `copy` makes through its
// arguments, so a caller that passes one array twice to `wrapCopy` is refused. `copy` stores the second cell plus one, so the shared
// array changes.
fun copy(a: IntArray, b: IntArray, i: Int) {
    a[i] = b[i] + 1
}

fun wrapCopy(x: IntArray, y: IntArray, i: Int) {
    copy(x, y, i)
}

fun callWrapSame(a: IntArray, i: Int) {
    wrapCopy(a, a, i)
}

object OwnSummaryTransitiveDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(4)
        a[1] = 5
        callWrapSame(a, 1)
        if (a[1] != 6) throw IllegalStateException("callWrapSame")
    }
}
