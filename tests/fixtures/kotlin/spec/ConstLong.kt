// achates-fixture
// source: jvm-spec
// feature: ConstLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: lconst_0, lconst_1 and ldc2_w. A Kotlin hex literal above Long.MAX_VALUE is an error, so the two values
// with the sign bit set are written in decimal or as Long.MIN_VALUE. `cWidenedInt` returns the Int constant 7 where a Long is
// expected: Kotlin does not convert it implicitly, so it writes 7L, the same constant.
fun cZero(): Long = 0L
fun cOne(): Long = 1L
fun cTwo(): Long = 2L
fun cMinus1(): Long = -1L
fun cFive(): Long = 5L
fun cIntMaxPlus1(): Long = 2147483648L
fun cPow32(): Long = 4294967296L
fun cMax(): Long = 9223372036854775807L
fun cMin(): Long = Long.MIN_VALUE
fun cHex(): Long = -3819410108451629448L
fun cShifted(): Long = 1L shl 40
fun cWidenedInt(): Long = 7L

fun addBig(x: Long): Long = x + 4294967296L
fun addOne(x: Long): Long = x + 1L
fun mulMinusOne(x: Long): Long = x * -1L
fun xorMin(x: Long): Long = x xor Long.MIN_VALUE
