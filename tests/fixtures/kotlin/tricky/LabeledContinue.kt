// achates-fixture
// source: tricky-source
// feature: LabeledContinue
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-continue

package tricky

// Twin of the Java file: `continue@outer` from the inner loop of a `for` and of a `while`; for the `while`, the continue goes
// back to the test.
fun sumSkip(skip: Int): Int {
    var s = 0
    outer@ for (i in 0 until 8) {
        for (j in 0 until 8) {
            if (j == skip) continue@outer
            s += i * j + 1
        }
    }
    return s
}
fun whileContinue(k: Int): Int {
    var i = 0
    var s = 0
    outer@ while (i < 10) {
        i++
        var j = 0
        while (j < 10) {
            j++
            if ((i + j) % 3 == k) continue@outer
            s += j
        }
        s += 1000
    }
    return s
}
fun longSum(m: Long): Long {
    var s = 0L
    outer@ for (i in 0 until 6) {
        for (j in 0 until 6) {
            if (i * j > m) continue@outer
            s += i.toLong() shl j
        }
    }
    return s
}
