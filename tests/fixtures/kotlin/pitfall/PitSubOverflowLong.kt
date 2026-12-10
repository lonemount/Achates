// achates-fixture
// source: pitfall
// feature: PitSubOverflowLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall

// Twin of the Java file. Pitfall: Long subtraction wraps: MIN - 1 == MAX, 0 - MIN == MIN.
fun sub(a: Long, b: Long): Long = a - b
fun subOne(a: Long): Long = a - 1L
fun fromZero(b: Long): Long = 0L - b
fun subMax(a: Long): Long = a - Long.MAX_VALUE
fun subMin(a: Long): Long = a - Long.MIN_VALUE
