// achates-fixture
// source: tricky-source
// feature: KtWhenInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:when-int
// method: classify
// method: nameOf
// method: daysIn
// method: scale
// method: longKey
// method: sparseKey
// method: negKey
// method: whenInLoop
// bound: n in -3..2000

package tricky

// `when` on an Int with constant branches. kotlinc writes a `tableswitch` for consecutive keys and a `lookupswitch` for keys
// that are far apart (JVMS 6.5), and an `else` branch is the switch's default; a branch with several keys (`1, 3 -> …`)
// jumps to the same code from each key. A `when` on an Int has no fall-through. As a statement it need not have an `else`.
fun classify(x: Int): Int =
    when (x) {
        0 -> 100
        1 -> 101
        2 -> 102
        3, 4 -> 103
        else -> -1
    }
fun nameOf(x: Int): Int {
    var r = 0
    when (x) {
        1 -> r = 11
        2 -> r = 22
        3 -> r = 33
    }
    return r
}
fun daysIn(month: Int): Int =
    when (month) {
        2 -> 28
        4, 6, 9, 11 -> 30
        1, 3, 5, 7, 8, 10, 12 -> 31
        else -> 0
    }
fun scale(x: Int): Int {
    val k = when (x) {
        1 -> 10
        2 -> 20
        4 -> 40
        else -> 1
    }
    return x * k
}
fun longKey(x: Int): Long =
    when (x) {
        0 -> 1L
        1 -> 4294967296L
        2 -> -1L
        else -> Long.MIN_VALUE
    }
fun sparseKey(x: Int): Int =
    when (x) {
        -100000 -> 1
        7 -> 2
        1000000 -> 3
        Int.MAX_VALUE -> 4
        else -> 0
    }
fun negKey(x: Int): Int =
    when (x) {
        -2 -> 5
        -1 -> 4
        0 -> 3
        1 -> 2
        else -> 1
    }
fun whenInLoop(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s += when (i % 5) {
            0 -> 1
            1, 2 -> 10
            3 -> 100
            else -> 1000
        }
    }
    return s
}
