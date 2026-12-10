// achates-fixture
// source: tricky-source
// feature: RecursionArray
// compilers: kotlinc
// milestone: M4
// method: fill
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: sumFrom
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: reverse
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: sumRange
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100, lo in -2..100, hi in -2..100
// method: ping
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: pong
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: copyRec
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:call-sites
// bound: len(dst) in 0..100, len(src) in 0..100
// method: selfCopyRec
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: RecursionArrayDriver#run
// covers: tricky:recursion-direct, rule:call-sites
// method: spreadRec
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: RecursionArrayDriver#run
// covers: tricky:recursion-direct, rule:params-borrowed

package tricky

// Twin of the Java file: top-level functions (the facade class `RecursionArrayKt`), no `tailrec`, so kotlinc keeps each call. The
// parameter checks (`Intrinsics.checkNotNullParameter`) are `check.nonnull`, no-ops on a parameter. `fill`, `reverse`, `ping` and
// `pong` write into the array they were given and call themselves or each other with the same array; `sumFrom` and `sumRange`
// read it. `selfCopyRec` passes one array for the two parameters of `copyRec`, which writes the first and reads the second
// (`ALIAS_ARGS`); `spreadRec` stores a row of its parameter into the next slot (`ALIAS_STORE`). `copyRec` stores `src[i] + 1`, so the array passed twice changes.
fun fill(a: IntArray, i: Int, v: Int) {
    if (i >= a.size) return
    a[i] = v + i
    fill(a, i + 1, v)
}

fun sumFrom(a: IntArray, i: Int): Int {
    if (i >= a.size) return 0
    return a[i] + sumFrom(a, i + 1)
}

fun reverse(a: IntArray, lo: Int, hi: Int) {
    if (lo >= hi) return
    val t = a[lo]
    a[lo] = a[hi]
    a[hi] = t
    reverse(a, lo + 1, hi - 1)
}

fun sumRange(a: IntArray, lo: Int, hi: Int): Int {
    if (lo >= hi) return 0
    if (hi - lo == 1) return a[lo]
    val mid = lo + (hi - lo) / 2
    return sumRange(a, lo, mid) + sumRange(a, mid, hi)
}

fun ping(a: IntArray, i: Int) {
    if (i >= a.size) return
    a[i] = a[i] + 1
    pong(a, i + 1)
}

fun pong(a: IntArray, i: Int) {
    if (i >= a.size) return
    a[i] = a[i] * 2
    ping(a, i + 1)
}

fun copyRec(dst: IntArray, src: IntArray, i: Int) {
    if (i >= dst.size || i >= src.size) return
    dst[i] = src[i] + 1
    copyRec(dst, src, i + 1)
}

fun selfCopyRec(a: IntArray) {
    copyRec(a, a, 0)
}

fun spreadRec(m: Array<IntArray>, i: Int) {
    if (i >= m.size - 1) return
    m[i + 1] = m[i]
    spreadRec(m, i + 1)
}

object RecursionArrayDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(4)
        a[0] = 3
        a[1] = 5
        selfCopyRec(a)
        if (a[0] != 4 || a[1] != 6) throw IllegalStateException("selfCopyRec")
        val m = Array(3) { IntArray(2) }
        m[0][0] = 1
        spreadRec(m, 0)
        m[0][0] = 7
        if (m[2][0] != 7) throw IllegalStateException("not shared")
    }
}
