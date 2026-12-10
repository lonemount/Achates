// achates-fixture
// source: pitfall
// feature: PitFloorDivMod
// compilers: kotlinc
// milestone: M5
// covers: pitfall:division-rounding@int, pitfall:remainder-sign@int, corner:floor-div-mod@int
// method: truncDiv
// verdict: ACCEPT
// evidence: diff+monitor
// method: truncRem
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorDivHand
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorModHand
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorDivLib
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorDiv(II)I
// evidence: none
// method: floorModLib
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// evidence: none

package pitfall

// Twin of the Java file. `/` and `%` round toward zero; `java.lang.Math.floorDiv` and `floorMod` (called by their Java names: not
// Kotlin's `Int.floorDiv`, which is inline stdlib code) are no rows of docs/ir-spec.md 7.2, so a call has no model. The hand-written
// versions are accepted.
fun truncDiv(a: Int, b: Int): Int = a / b

fun truncRem(a: Int, b: Int): Int = a % b

fun floorDivHand(a: Int, b: Int): Int {
    var q = a / b
    if (a % b != 0 && (a xor b) < 0) q--
    return q
}

fun floorModHand(a: Int, b: Int): Int {
    var r = a % b
    if (r != 0 && (r xor b) < 0) r += b
    return r
}

fun floorDivLib(a: Int, b: Int): Int = java.lang.Math.floorDiv(a, b)

fun floorModLib(a: Int, b: Int): Int = java.lang.Math.floorMod(a, b)
