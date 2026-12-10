// achates-fixture
// source: jvm-spec
// feature: LookupSwitch
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: sparse
// method: viaShift
// bound: x in -2..34
// method: unsortedScaled
// bound: x in -8..14
// method: twoKeys
// method: viaBreak
// bound: x in -4..6
// method: negKeysScaled
// bound: x in -6..6

package spec

// Twin of the Java file: a `when` on an `Int` with keys far apart is a `lookupswitch` (checked with `javap`), with the pairs sorted by
// key whatever the source order is. `viaShift` switches on `1 shl x` (the count wraps at 32), `unsortedScaled` writes its keys out of
// order, `twoKeys` is the smallest sparse `when`.
fun sparse(x: Int): Int = when (x) {
    1 -> 10
    100 -> 20
    10000 -> 30
    1000000 -> 40
    else -> -1
}
fun viaShift(x: Int): Int = when (1 shl x) {
    1 -> 1
    16 -> 2
    256 -> 3
    65536 -> 4
    1073741824 -> 5
    Int.MIN_VALUE -> 6
    else -> 0
}
fun unsortedScaled(x: Int): Int = when (x * 100) {
    900 -> 1
    500 -> 2
    7000 -> 3
    -400 -> 4
    200 -> 5
    else -> 0
}
fun twoKeys(x: Int): Int = when (x) {
    0 -> 5
    1000 -> 6
    else -> 7
}
fun viaBreak(x: Int): Int {
    var r = 1
    when (x * 1000) {
        0 -> r = 10
        3000 -> r = 20
        -2000 -> r = 30
        5000 -> r = 40
        else -> r = -r
    }
    return r * 3
}
fun negKeysScaled(x: Int): Int = when (x shl 16) {
    -196608 -> 1
    -65536 -> 2
    0 -> 3
    131072 -> 4
    else -> 0
}
