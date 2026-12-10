// achates-fixture
// source: tricky-source
// feature: DoWhile
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:do-while
// method: sumTo
// bound: n in -5..2000
// method: digitsCount
// method: halvings
// method: fixedCount
// method: lastDigitSum

package tricky

// Twin of the Java file. A do-while runs its body at least once, whatever the condition says at the start: `sumTo(-5)` still
// adds 0, and `digitsCount(0)` is 1. `sumTo` counts to `n`, so `n` is bounded: with `n` = MAX the test `i <= n` never fails.
fun sumTo(n: Int): Int {
    var s = 0
    var i = 0
    do {
        s += i
        i++
    } while (i <= n)
    return s
}
fun digitsCount(x: Int): Int {
    var y = x
    var c = 0
    do {
        c++
        y /= 10
    } while (y != 0)
    return c
}
fun halvings(x: Long): Int {
    var y = x
    var c = 0
    do {
        y = y shr 1
        c++
    } while (y > 0)
    return c
}
fun fixedCount(a: Int): Int {
    var i = 0
    var r = a
    do {
        r = r * 31 + i
        i++
    } while (i < 5)
    return r
}
fun lastDigitSum(x: Int): Int {
    var y = x
    var s = 0
    do {
        s += y % 10
        y /= 10
    } while (y != 0)
    return s
}
