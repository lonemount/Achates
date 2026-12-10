// achates-fixture
// source: pitfall
// feature: PitAbsMin
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:abs-min@int, corner:abs-min@long

package pitfall

// Twin of the Java file. Corner: `Math.abs(MIN)` is `MIN` at both widths (the negation wraps), so `abs(x) < 0` holds for `x == MIN`.
fun abs(x: Int): Int = java.lang.Math.abs(x)

fun absLong(x: Long): Long = java.lang.Math.abs(x)

fun absNegative(x: Int): Boolean = java.lang.Math.abs(x) < 0

fun absNegativeLong(x: Long): Boolean = java.lang.Math.abs(x) < 0L

fun absOfMin(): Int = java.lang.Math.abs(Int.MIN_VALUE)

fun absOfMinLong(): Long = java.lang.Math.abs(Long.MIN_VALUE)
