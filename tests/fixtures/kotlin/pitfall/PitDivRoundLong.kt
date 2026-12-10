// achates-fixture
// source: pitfall
// feature: PitDivRoundLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:division-rounding@long

package pitfall

// Twin of the Java file. Pitfall: Long `/` truncates toward zero; `shr 1` floors.
fun div(a: Long, b: Long): Long = a / b
fun half(a: Long): Long = a / 2L
fun divByNegTwo(a: Long): Long = a / -2L
fun divSevenBy(b: Long): Long = 7L / b
fun divNegSevenBy(b: Long): Long = -7L / b
fun floorHalf(a: Long): Long = a shr 1
fun halfMinusFloor(a: Long): Long = a / 2L - (a shr 1)
