// achates-fixture
// source: tricky-source
// feature: LoopZeroIter
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-zero-iterations
// method: whileZero
// bound: n in -5..2000
// method: forZero
// bound: n in -5..2000
// method: neverTrue
// method: emptyRange
// bound: lo in -1000..1000, hi in -1000..1000
// method: zeroOrOne
// bound: n in -3..3
// method: assignInTest
// bound: a in -5..2000

package tricky

// Twin of the Java file. Loops whose body does not run for some or all inputs: the value after the loop is the value before
// it. `neverTrue`'s test is false for every `x`. A `while` and a `for` test first, so a false test skips the body; `zeroOrOne`
// runs a do-while after a guard that makes the zero case explicit.
fun whileZero(n: Int): Int {
    var s = 7
    var i = 0
    while (i < n) {
        s += i
        i++
    }
    return s
}
fun forZero(n: Int): Int {
    var s = 0
    for (i in 0 until n) s += 2
    return s
}
fun neverTrue(x: Int): Int {
    var s = 5
    while (x != x) {
        s++
    }
    return s
}
fun emptyRange(lo: Int, hi: Int): Int {
    var s = 0
    for (i in lo until hi) s += i
    return s
}
// Kotlin has no assignment inside a condition, so the Java file's `while ((x = step(a + i)) > 0)` becomes a read of `x` before
// the loop and a store at its end.
fun step(i: Int): Int = 10 - i * 3
fun assignInTest(a: Int): Int {
    var s = 0
    var i = 0
    var x = step(a + i)
    while (x > 0) {
        s += x
        i++
        x = step(a + i)
    }
    return s
}
fun zeroOrOne(n: Int): Int {
    var s = 100
    if (n > 0) {
        var i = 0
        do {
            s += 1
            i++
        } while (i < n)
    }
    return s
}
