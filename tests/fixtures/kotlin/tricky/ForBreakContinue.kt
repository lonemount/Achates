// achates-fixture
// source: tricky-source
// feature: ForBreakContinue
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:for-break-continue
// method: sumSkipBreak
// bound: n in 0..2000
// method: firstMultiple
// method: longAccumulate
// bound: n in 0..2000
// method: continueFirst
// bound: n in -3..2000

package tricky

// Twin of the Java file. A loop with both `continue` (which runs the update and then the test) and `break` (which does not).
// Kotlin's `for (i in 0 until n)` has no update expression of its own: the loop counter is bumped at the bottom, and
// `continue` goes there.
// (`continue` alone on a line of its own makes kotlinc write a `nop`, which the lifter refuses; `continueFirst` has it on the line of `for`.)
fun sumSkipBreak(n: Int, stop: Int): Int {
    var s = 0
    for (i in 0 until n) {
        if (i % 3 == 0) continue
        if (i > stop) break
        s += i
    }
    return s
}
fun firstMultiple(k: Int): Int {
    var r = 0
    for (i in 1 until 100) {
        if (i % 7 != 0) continue
        if (i * k > 500) break
        r = i
    }
    return r
}
fun longAccumulate(n: Int, seed: Long): Long {
    var acc = seed
    for (i in 0 until n) {
        if ((i and 1) != 0) continue
        acc = acc * 31 + i
        if (acc < 0) break
    }
    return acc
}
fun continueFirst(n: Int): Int {
    var c = 0
    for (i in 0 until n) { continue }
    for (i in 0 until n) {
        if (i == 5) break
        c++
    }
    return c
}
