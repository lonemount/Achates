// achates-fixture
// source: tricky-source
// feature: SwitchDense
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-dense
// method: dense
// bound: x in -1..6
// method: denseAssign
// bound: x in -1..6
// method: denseHoles
// bound: x in -1..8
// method: denseNegative
// bound: x in -4..4
// method: denseNoDefault
// bound: x in 8..14
// method: denseLong
// bound: x in -1..4
// method: denseAtMin
// method: denseAtMax

package tricky

// Twin of the Java file. A `when` over consecutive int constants: kotlinc writes a `tableswitch` (JVMS 6.5), with a jump offset
// for each key from `low` to `high` and one for the `else` branch. A key missing in the middle (`denseHoles`) still gets a
// slot, which points to `else`. The selector is bounded to the keys and a little beyond, so that the generated inputs reach
// every case; a selector of MIN or MAX reaches `else` only.
fun dense(x: Int): Int {
    when (x) {
        0 -> return 10
        1 -> return 11
        2 -> return 14
        3 -> return 19
        4 -> return 26
        else -> return -1
    }
}
fun denseAssign(x: Int): Int {
    val r = when (x) {
        1 -> 100
        2 -> 200
        3 -> 300
        4 -> 400
        5 -> 500
        else -> 0
    }
    return r
}
fun denseHoles(x: Int): Int {
    when (x) {
        1 -> return 1
        2 -> return 4
        4 -> return 16
        5 -> return 25
        7 -> return 49
        else -> return 0
    }
}
fun denseNegative(x: Int): Int {
    when (x) {
        -2 -> return 5
        -1 -> return 3
        0 -> return 0
        1 -> return 3
        2 -> return 5
        else -> return 99
    }
}
fun denseNoDefault(x: Int): Int {
    var r = 5
    when (x) {
        10 -> r = 1
        11 -> r = 2
        12 -> r = 3
    }
    return r
}
// A switch whose `low` is MIN and one whose `high` is MAX: the table length `high - low + 1` must not be computed in int. The
// edge values reach every key.
fun denseAtMin(x: Int): Int {
    when (x) {
        Int.MIN_VALUE -> return 1
        Int.MIN_VALUE + 1 -> return 2
        Int.MIN_VALUE + 2 -> return 3
        else -> return 0
    }
}
fun denseAtMax(x: Int): Int {
    when (x) {
        Int.MAX_VALUE - 2 -> return 1
        Int.MAX_VALUE - 1 -> return 2
        Int.MAX_VALUE -> return 3
        else -> return 0
    }
}
fun denseLong(x: Int): Long {
    when (x) {
        0 -> return 1L
        1 -> return 1L shl 33
        2 -> return -1L
        3 -> return Long.MAX_VALUE
        else -> return Long.MIN_VALUE
    }
}
