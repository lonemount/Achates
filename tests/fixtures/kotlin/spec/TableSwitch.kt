// achates-fixture
// source: jvm-spec
// feature: TableSwitch
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: dense
// bound: x in -3..8
// method: denseWide
// method: viaBreak
// bound: x in -3..8
// method: grouped
// bound: x in -3..8
// method: offset
// bound: x in 95..110
// method: holes
// bound: x in -2..8
// method: longSelector
// method: afterSwitch
// bound: x in -3..8

package spec

// Twin of the Java file: a `when` on an `Int` with dense constant keys is a `tableswitch` (kotlinc 2.4.20, checked with `javap`).
// `dense` is bounded so that every key and the values next to the range are reached; `denseWide` is not, so MIN, MAX and -1 take
// `else`. A `when` has no fall-through, so `grouped` lists several keys for one branch. `holes` leaves key 3 out, `longSelector`
// switches on `x.toInt()`.
fun dense(x: Int): Int = when (x) {
    0 -> 100
    1 -> 101
    2 -> 102
    3 -> 103
    4 -> 104
    else -> -1
}
fun denseWide(x: Int): Int = when (x) {
    0 -> 100
    1 -> 101
    2 -> 102
    3 -> 103
    4 -> 104
    else -> -1
}
fun viaBreak(x: Int): Int {
    var r = 7
    when (x) {
        0 -> r = 10
        1 -> r = 20
        2 -> r = 30
        3 -> r = 40
        else -> r = r * 2
    }
    return r + 1
}
fun grouped(x: Int): Int = when (x) {
    1, 2, 3 -> 1
    4, 5 -> 2
    6 -> 3
    else -> 0
}
fun offset(x: Int): Int = when (x) {
    100 -> 1
    101 -> 2
    102 -> 3
    103 -> 4
    104 -> 5
    else -> 0
}
fun holes(x: Int): Int = when (x) {
    0 -> 10
    1 -> 11
    2 -> 12
    4 -> 14
    5 -> 15
    else -> -1
}
fun longSelector(x: Long): Int = when (x.toInt()) {
    0 -> 100
    1 -> 101
    2 -> 102
    3 -> 103
    else -> -1
}
fun afterSwitch(x: Int): Int {
    val r: Int
    when (x) {
        0 -> r = 2
        1 -> r = 3
        2 -> r = 5
        else -> r = 7
    }
    return r * r + x
}
