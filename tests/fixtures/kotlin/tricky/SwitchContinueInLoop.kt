// achates-fixture
// source: tricky-source
// feature: SwitchContinueInLoop
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-in-loop
// method: skipCases
// bound: n in -2..2000
// method: whileContinue
// bound: n in -2..2000
// method: doWhileContinue
// method: continueOuter

package tricky

// Twin of the Java file. `continue` inside a `when` inside a loop goes to the loop's next turn and skips the code after the
// `when` (Kotlin 1.4 and later). In a `for` it goes to the counter's update, in a `while` to the test, in a do-while to the
// condition at the bottom. A `when` has no fall-through: the branches write out what the Java file reaches by falling through.
fun skipCases(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        when (i % 3) {
            0 -> continue
            1 -> s += i
            else -> s += 2
        }
        s++
    }
    return s
}
fun whileContinue(n: Int): Int {
    var i = 0
    var s = 0
    while (i < n) {
        i++
        when (i and 3) {
            1 -> continue
            2 -> s += 10
            else -> s += i
        }
        s = s xor 1
    }
    return s
}
fun doWhileContinue(a: Int): Int {
    var i = 0
    var s = a
    do {
        i++
        when (i % 4) {
            3 -> continue
            0 -> {
                s += 5
                s -= 1
            }
            else -> s -= 1
        }
        s *= 3
    } while (i < 12)
    return s
}
fun continueOuter(skip: Int): Int {
    var s = 0
    outer@ for (i in 0 until 5) {
        for (j in 0 until 5) {
            when (j) {
                1 -> if (skip == i) continue@outer
                3 -> continue
                else -> s += i + j
            }
            s += 100
        }
    }
    return s
}
