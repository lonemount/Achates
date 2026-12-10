// achates-fixture
// source: tricky-source
// feature: LoopStepN
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-step
// method: step2
// bound: n in -4..4000
// method: step3
// bound: n in -4..4000
// method: stepDown
// bound: n in -4..3000
// method: stepBy
// bound: n in -4..3000, k in 1..50
// method: untilOverflow
// method: untilOverflowLong
// method: stepLong
// bound: n in -4..4000

package tricky

// Twin of the Java file. Loops with a step other than 1: +2, +3, -1 and a step that comes from a parameter (bounded to be
// positive). They are `while` loops, since the `step` of a range is `KtStep`'s. In `untilOverflow` and `untilOverflowLong` the
// counter grows by 2^20 and 2^52 and the loop ends when the counter wraps to a negative value, after at most about 2,048
// turns: the exit is the overflow, and the loop is bounded for every start.
fun step2(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += i
        i += 2
    }
    return s
}
fun step3(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s = s xor (i * 3)
        i += 3
    }
    return s
}
fun stepDown(n: Int): Int {
    var c = 0
    var i = n
    while (i > 0) {
        c += i and 3
        i--
    }
    return c
}
fun stepBy(n: Int, k: Int): Int {
    var c = 0
    var i = 0
    while (i < n) {
        c++
        i += k
    }
    return c
}
fun untilOverflow(start: Int): Int {
    var i = start
    var c = 0
    while (i >= 0) {
        i += 1 shl 20
        c++
    }
    return c
}
fun untilOverflowLong(start: Long): Int {
    var i = start
    var c = 0
    while (i >= 0) {
        i += 1L shl 52
        c++
    }
    return c
}
fun stepLong(n: Long): Long {
    var s = 0L
    var i = 0L
    while (i < n) {
        s += i
        i += 7
    }
    return s
}
