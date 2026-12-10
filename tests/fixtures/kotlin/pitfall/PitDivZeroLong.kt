// achates-fixture
// source: pitfall
// feature: PitDivZeroLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 ldiv, lrem): a zero divisor throws ArithmeticException, also when the dividend is 0.
fun div(a: Long, b: Long): Long = a / b
fun rem(a: Long, b: Long): Long = a % b
fun divByZero(a: Long): Long = a / 0L
fun remByZero(a: Long): Long = a % 0L
fun zeroDiv(b: Long): Long = 0L / b
fun zeroRem(b: Long): Long = 0L % b
