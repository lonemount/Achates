// achates-fixture
// source: ownership-rule
// feature: OwnFreshFilledReturn
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: squares
// bound: n in -3..40
// method: prefixSums
// bound: n in -3..40

package ownership

// Twin of the Java file: allocate, fill in a loop, return.
fun squares(n: Int): IntArray {
    val r = IntArray(n)
    var i = 0
    while (i < r.size) {
        r[i] = i * i
        i++
    }
    return r
}

fun prefixSums(n: Int): LongArray {
    val r = LongArray(n)
    var s = 0L
    var i = 0
    while (i < r.size) {
        s += i
        r[i] = s
        i++
    }
    return r
}
