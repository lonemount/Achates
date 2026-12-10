// achates-fixture
// source: tricky-source
// feature: KtUntil
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-until
// method: sumUntil
// bound: n in -5..3000
// method: countUntil
// bound: n in -5..3000
// method: untilLong
// bound: n in -5..3000
// method: untilExpr
// bound: n in -5..3000
// method: nestedUntil
// bound: n in -2..60, m in -2..60
// method: untilVar
// bound: lo in -1000..1000, hi in -1000..1000

package tricky

// `for (i in a until b)` is the loop `i = a; while (i < b) { …; i++ }`: kotlinc computes the end once, before the loop, and
// writes no `IntRange` object. `until` leaves the end out, so an empty range (a >= b) runs zero times. The loops that count
// to `n` are bounded.
fun sumUntil(n: Int): Int {
    var s = 0
    for (i in 0 until n) s += i
    return s
}
fun countUntil(n: Int): Int {
    var c = 0
    for (i in 1 until n) c++
    return c
}
fun untilLong(n: Long): Long {
    var s = 0L
    for (i in 0L until n) s += i
    return s
}
// The end is an expression that is computed once, even when the body changes the variables it uses.
fun untilExpr(n: Int): Int {
    var m = n
    var c = 0
    for (i in 0 until m + 2) {
        m += 5
        c++
    }
    return c * 1000 + m
}
fun nestedUntil(n: Int, m: Int): Int {
    var s = 0
    for (i in 0 until n) {
        for (j in i until m) s += i * j
    }
    return s
}
fun untilVar(lo: Int, hi: Int): Int {
    var s = 0
    for (i in lo until hi) s += i
    return s
}
