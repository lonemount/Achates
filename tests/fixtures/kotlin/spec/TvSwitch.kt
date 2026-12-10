// achates-fixture
// source: jvm-spec
// feature: TvSwitch
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-switch, tricky:switch-fallthrough
// method: earlyReturn
// method: defaultOnly
// method: defaultMiddle
// method: sparse
// method: dense
// method: negativeKeys
// method: grouped
// method: breakInLoop
// bound: n in -2..30
// method: charSwitch

package spec

// Twin of the Java file (M12-F1): `when` on an Int. Kotlin has no fall-through, so `grouped` (several keys for one arm) stands for it; a `when`
// whose arms are consecutive keys is a tableswitch, a sparse one a lookupswitch.
fun earlyReturn(x: Int): Int {
    when (x) {
        1 -> return 10
        2 -> return 20
        3 -> return 30
        else -> {}
    }
    return -1
}

fun defaultOnly(x: Int): Int {
    var r = 3
    when (x) {
        else -> r = x + 1
    }
    return r
}

fun defaultMiddle(x: Int): Int = when (x) {
    0 -> 100
    7 -> 300
    else -> 200
}

fun sparse(x: Int): Int = when (x) {
    -1000000 -> 1
    0 -> 2
    1000000 -> 3
    Int.MAX_VALUE -> 4
    Int.MIN_VALUE -> 5
    else -> 0
}

fun dense(x: Int): Int = when (x) {
    0 -> 5
    1 -> 4
    2 -> 3
    3 -> 2
    4 -> 1
    else -> -1
}

fun negativeKeys(x: Int): Int = when (x) {
    -2 -> 1
    -1 -> 2
    0 -> 3
    else -> 4
}

fun grouped(x: Int): Int = when (x) {
    1, 2 -> 11
    3 -> 12
    else -> 13
}

fun breakInLoop(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        when (i % 4) {
            0 -> s += 1
            1 -> {
                i++
                continue
            }
            2 -> s += 100
            else -> s += 10000
        }
        s += 7
        i++
    }
    return s
}

fun charSwitch(c: Char): Int = when (c) {
    'a' -> 1
    'z' -> 26
    '￿' -> 9
    else -> 0
}
