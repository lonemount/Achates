// achates-fixture
// source: tricky-source
// feature: KtDownTo
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-downto
// method: sumDown
// bound: n in -5..3000
// method: downToOne
// bound: n in -5..3000
// method: downLong
// bound: n in -5..3000
// method: downVar
// bound: lo in -1000..1000, hi in -1000..1000
// method: firstDivisible
// bound: n in -5..3000

package tricky

// `for (i in a downTo b)` counts down and includes `b`: `i = a; while (i >= b) { …; i-- }`. An empty range (a < b) runs
// zero times. The loops that count from `n` are bounded.
fun sumDown(n: Int): Int {
    var s = 0
    for (i in n downTo 0) s += i
    return s
}
fun downToOne(n: Int): Int {
    var s = 1
    for (i in n downTo 1) s = s * 3 + i
    return s
}
fun downLong(n: Long): Long {
    var s = 0L
    for (i in n downTo 1L) s += i
    return s
}
fun downVar(lo: Int, hi: Int): Int {
    var s = 0
    for (i in hi downTo lo) s += i
    return s
}
fun firstDivisible(n: Int): Int {
    for (i in n downTo 1) {
        if (i % 7 == 0) return i
    }
    return -1
}
