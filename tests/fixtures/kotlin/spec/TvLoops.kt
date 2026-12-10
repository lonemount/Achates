// achates-fixture
// source: jvm-spec
// feature: TvLoops
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-loops, tricky:labeled-break
// method: nested
// bound: n in -3..30
// method: labeledBreak
// bound: n in -3..30
// method: labeledContinue
// bound: n in -3..30
// method: breakAndContinue
// bound: n in -3..40
// method: noExitReturn
// method: noExitThrows
// method: doWhile
// bound: n in -3..400
// method: longCounter
// bound: n in -3..300
// method: threeDeep
// bound: n in -3..9

package spec

// Twin of the Java file (M12-F1): nested loops with labeled break and continue, a loop with no exit of its own, and counted loops. Kotlin has
// no C-style `for`, so the counters are `while` loops over a local.
fun nested(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        var j = 0
        while (j < n) {
            s += i * j
            j++
        }
        i++
    }
    return s
}

fun labeledBreak(n: Int, stop: Int): Int {
    var s = 0
    outer@ for (i in 0 until n) {
        for (j in 0 until n) {
            if (i * j == stop) break@outer
            s += j
        }
        s += 100
    }
    return s
}

fun labeledContinue(n: Int, skip: Int): Int {
    var s = 0
    outer@ for (i in 0 until n) {
        for (j in 0 until n) {
            if (j == skip) continue@outer
            s += j + i
        }
        s += 1000
    }
    return s
}

fun breakAndContinue(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        if ((i and 1) == 0) {
            i++
            continue
        }
        if (i > 15) break
        s += i
        i++
    }
    return s
}

fun noExitReturn(a: IntArray, target: Int): Int {
    var i = 0
    while (true) {
        if (i >= a.size) return -1
        if (a[i] == target) return i
        i++
    }
}

fun noExitThrows(a: IntArray): Int {
    var s = 0
    var i = 0
    while (true) {
        s += a[i]
        i++
    }
}

fun doWhile(n: Int): Int {
    var s = 0
    var i = n
    do {
        s += i
        i -= 3
    } while (i > 0)
    return s
}

fun longCounter(n: Long): Long {
    var s = 0L
    var i = 0L
    while (i < n) {
        s += i
        i += 5
    }
    return s
}

fun threeDeep(n: Int): Int {
    var c = 0
    a@ for (i in 0 until n) {
        for (j in 0 until n) {
            for (k in 0 until n) {
                if (k > j) continue@a
                if (i + j + k > 12) break@a
                c++
            }
        }
    }
    return c
}
