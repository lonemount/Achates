// achates-fixture
// source: tricky-source
// feature: SwitchBreakInLoop
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-in-loop
// method: loopSwitch
// bound: n in -2..2000
// method: whileSwitch
// bound: n in -2..2000
// method: breakLoopFromSwitch
// bound: stop in -1..12
// method: fixedLoop
// method: plainBreakLeavesLoop
// bound: n in -2..2000

package tricky

// Twin of the Java file, with one difference of the language: in Kotlin (1.4 and later) an unlabeled `break` or `continue` in
// a `when` that sits in a loop belongs to the loop, since a `when` is not a loop or a switch statement of its own. So a `when`
// branch that ends has no `break` of its own to write, the code after the `when` still runs, and `plainBreakLeavesLoop`
// shows the other side: a bare `break` inside the `when` leaves the loop. `breakLoopFromSwitch` does it with a label. The
// loops that count to `n` are bounded.
fun loopSwitch(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        when (i % 4) {
            0 -> s += 1
            1 -> s += 10
            2 -> {
                s += 100
                s += 1000
            }
            else -> s += 1000
        }
        s += 3
    }
    return s
}
fun whileSwitch(n: Int): Int {
    var i = 0
    var s = 0
    while (i < n) {
        when (i and 1) {
            0 -> s += i
            else -> s -= 1
        }
        i++
    }
    return s
}
fun breakLoopFromSwitch(stop: Int): Int {
    var c = 0
    loop@ for (i in 0 until 10) {
        when (i) {
            5 -> {
                if (stop == i) break@loop
                c += 100
            }
            8 -> break@loop
            else -> c++
        }
        c += 2
    }
    return c
}
fun fixedLoop(a: Int): Int {
    var r = a
    for (i in 0 until 6) {
        when (i) {
            0 -> r += 1
            3 -> r *= 2
            else -> r = r xor i
        }
    }
    return r
}
fun plainBreakLeavesLoop(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        when (i) {
            7 -> break
            3 -> s += 50
            else -> s += i
        }
        s += 1
    }
    return s
}
