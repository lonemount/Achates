// achates-fixture
// source: pitfall
// feature: PitDivRoundInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:division-rounding@int

package pitfall

// Twin of the Java file. Pitfall: `/` truncates toward zero (-7 / 2 == -3, 7 / -2 == -3), not toward negative infinity.
// `a shr 1` floors, so it differs from `a / 2` on negative odd values. No call: `Math.floorDiv` is M5.
fun div(a: Int, b: Int): Int = a / b
fun half(a: Int): Int = a / 2
fun divByNegTwo(a: Int): Int = a / -2
fun divSevenBy(b: Int): Int = 7 / b
fun divNegSevenBy(b: Int): Int = -7 / b
fun floorHalf(a: Int): Int = a shr 1
fun halfMinusFloor(a: Int): Int = a / 2 - (a shr 1)
