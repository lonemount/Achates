// achates-fixture
// source: jvm-spec
// feature: SwitchNegKeys
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: negLow
// bound: x in -6..5
// method: negOnly
// bound: x in -8..0
// method: crossZero
// method: extremes
// method: minMaxOnly
// method: negSparseShift
// bound: x in -4..3

package spec

// Twin of the Java file: keys that are negative and keys at the ends of `Int`. `negLow` has `low` -3, `negOnly` keys -5..-3 only,
// `crossZero` keys -1, 0 and 1; `extremes` and `minMaxOnly` have MIN and MAX as keys; `negSparseShift` has sparse negative keys.
fun negLow(x: Int): Int = when (x) {
    -3 -> 1
    -2 -> 2
    -1 -> 3
    0 -> 4
    1 -> 5
    2 -> 6
    else -> 0
}
fun negOnly(x: Int): Int = when (x) {
    -5 -> 50
    -4 -> 40
    -3 -> 30
    else -> 0
}
fun crossZero(x: Int): Int = when (x) {
    -1 -> 10
    0 -> 20
    1 -> 30
    else -> 40
}
fun extremes(x: Int): Int = when (x) {
    Int.MIN_VALUE -> 1
    -2147483647 -> 2
    -1 -> 3
    2147483646 -> 4
    Int.MAX_VALUE -> 5
    else -> 0
}
fun minMaxOnly(x: Int): Int = when (x) {
    Int.MIN_VALUE -> -1
    Int.MAX_VALUE -> 1
    else -> 0
}
fun negSparseShift(x: Int): Int = when (x shl 20) {
    -3145728 -> 1
    -1048576 -> 2
    0 -> 3
    2097152 -> 4
    else -> 0
}
