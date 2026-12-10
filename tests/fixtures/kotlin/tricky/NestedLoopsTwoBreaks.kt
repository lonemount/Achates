// achates-fixture
// source: tricky-source
// feature: NestedLoopsTwoBreaks
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-break, tricky:switch-in-loop, tricky:loop-two-breaks
// method: twoBreaksFor
// bound: n in -3..60, m in -3..60
// method: twoBreaksWhile
// bound: n in -3..60, m in -3..60
// method: threeLevels
// bound: n in -3..25, m in -3..25
// method: twoInts
// bound: n in -3..2000
// method: twoIntsParam
// bound: n in -3..2000
// method: twoLongs
// bound: n in -3..2000
// method: twoLongsParam
// bound: n in -3..2000
// method: switchThenRead
// bound: n in -3..2000
// method: whileSwitchThenRead
// bound: n in -3..2000

package tricky

// Twin of the Java file: an inner loop with two `break`s of its own inside an outer loop with a statement after it that runs
// for each exit; loops that leave two `Int` locals and two `Long` locals, read by an expression that is not symmetric in them;
// a `when` in a loop followed by a statement that reads what the branch wrote. An unlabeled `break` in Kotlin belongs to the
// innermost loop. A `when` has no `break` of its own, so the branches are assignments. Layout: the first statement of a `while
// (true)` shares its line, so that kotlinc writes no `nop`.
fun twoBreaksFor(n: Int, m: Int): Int {
    var s = 0
    for (i in 0 until n) {
        for (j in 0 until m) {
            if (j == 5) break
            if (i + j == 7) break
            s += 1
        }
        s += 100
    }
    return s
}
fun twoBreaksWhile(n: Int, m: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        var j = 0
        while (true) { if (j >= m) break
            if (i * j == 12) break
            s += j
            j++
        }
        s = s * 2 + j
        i++
    }
    return s
}
fun threeLevels(n: Int, m: Int): Int {
    var s = 0
    for (i in 0 until n) {
        for (j in 0 until m) {
            for (k in 0 until 20) {
                if (k == i) break
                if (k == j + 3) break
                s += 1
            }
            s += 10
        }
        s += 1000
    }
    return s
}
fun twoInts(n: Int): Int {
    var a = 1
    var b = 100
    for (i in 0 until n) {
        a += i
        b -= 2
    }
    return a * 3 - b
}
fun twoIntsParam(a0: Int, b0: Int, n: Int): Int {
    var a = a0
    var b = b0
    var i = 0
    while (i < n) {
        a = a * 3 + 1
        b = b - a
        i++
    }
    return a * 5 - b
}
fun twoLongs(n: Int): Long {
    var a = 5L
    var b = 1L shl 40
    for (i in 0 until n) {
        a += i.toLong() * i
        b = b xor a
    }
    return a * 3L - b
}
fun twoLongsParam(a0: Long, b0: Long, n: Int): Long {
    var a = a0
    var b = b0
    var i = 0
    while (i < n) {
        a = a * 3L + 1L
        b = b - a
        i++
    }
    return a * 5L - b
}
fun switchThenRead(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        val t: Int
        when (i and 3) {
            0 -> t = 5
            1 -> t = 7
            2 -> t = 11
            else -> t = 1
        }
        s += t * (i + 1)
    }
    return s
}
fun whileSwitchThenRead(n: Int): Int {
    var s = 0
    var i = 0
    var t = 0
    while (i < n) {
        when (i % 3) {
            0 -> t = t + 2
            1 -> t = t * 3
            else -> t = -t
        }
        s += t
        i++
    }
    return s
}
