// achates-fixture
// source: tricky-source
// feature: NestedLoopsContinueOuter
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-continue, tricky:nested-loops

package tricky

// Twin of the Java file: nested loops where the inner one continues the outer through a label and also breaks on its own;
// the code after the inner loop runs only for the outer iterations the inner loop did not skip.
fun triangle(m: Int): Int {
    var s = 0
    outer@ for (i in 0 until 10) {
        for (j in 0 until 10) {
            if (j > i) continue@outer
            if (i + j == m) break
            s += i - j
        }
        s += 1000
    }
    return s
}
fun doWhileOuter(skip: Int): Int {
    var i = 0
    var s = 0
    outer@ do {
        i++
        for (j in 0 until 5) {
            if (j == skip) continue@outer
            s += j
        }
        s += 100
    } while (i < 6)
    return s
}
fun threeLevels(x: Int): Int {
    var c = 0
    a@ for (i in 0 until 4) {
        b@ for (j in 0 until 4) {
            for (k in 0 until 4) {
                if (k == x) continue@b
                if (j + k == x) continue@a
                c++
            }
        }
    }
    return c
}
