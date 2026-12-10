// achates-fixture
// source: tricky-source
// feature: DoWhileContinue
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:do-while
// method: skipOdd
// bound: n in 0..2000
// method: skipMod
// method: continueAtBottom
// method: skipThenBreak
// bound: n in 0..2000

package tricky

// Twin of the Java file. `continue` in a do-while jumps to the condition at the bottom, not to the top of the body: the
// counter increment must come before the `continue` or the loop never ends. The two loops that depend on `n` are bounded; the
// others count to a constant.
fun skipOdd(n: Int): Int {
    var i = 0
    var s = 0
    do {
        i++
        if ((i and 1) == 1) continue
        s += i
    } while (i < n)
    return s
}
fun skipMod(x: Int): Int {
    var i = 0
    var s = 0
    do {
        i++
        if (i % 3 == x) continue
        s += i
    } while (i < 20)
    return s
}
fun continueAtBottom(a: Int): Int {
    var i = 0
    var s = a
    do {
        i++
        s = s xor i
        if (s < 0) continue
        s += 7
    } while (i < 12)
    return s
}
fun skipThenBreak(n: Int, stop: Int): Int {
    var i = 0
    var s = 0
    do {
        i++
        if (i % 2 == 0) continue
        if (i > stop) break
        s += i
    } while (i < n)
    return s
}
