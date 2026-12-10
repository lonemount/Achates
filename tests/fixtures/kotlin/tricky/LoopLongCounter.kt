// achates-fixture
// source: tricky-source
// feature: LoopLongCounter
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-long-counter
// method: sumLong
// bound: n in -10..3000
// method: sumRange
// bound: a in -1000..1000, b in -1000..1000
// method: shiftsToZero
// method: nearMax

package tricky

// Twin of the Java file. A `Long` loop counter: the test is `lcmp` followed by an `if<cond>`, and the counter is incremented
// with `lconst_1; ladd` (a long has no `iinc`). `sumLong` uses Kotlin's own `0L until n`, which kotlinc writes as a loop over
// a long counter; `sumRange` and `nearMax` use `while`, so that the exit test and the wrap-around of `start + 5` are the
// source's own.
fun sumLong(n: Long): Long {
    var s = 0L
    for (i in 0L until n) s += i
    return s
}
fun sumRange(a: Long, b: Long): Long {
    var s = 0L
    var i = a
    while (i <= b) {
        s += i
        i++
    }
    return s
}
fun shiftsToZero(x: Long): Long {
    var y = x
    var c = 0L
    while (y != 0L) {
        y = y ushr 1
        c++
    }
    return c
}
fun nearMax(start: Long): Int {
    var c = 0
    var i = start
    while (i < start + 5) {
        c++
        i++
    }
    return c
}
