// achates-fixture
// source: pitfall
// feature: PitMulOverflowLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall

// Twin of the Java file. Pitfall: the Long product wraps to 64 bits.
fun mul(a: Long, b: Long): Long = a * b
fun square(a: Long): Long = a * a
fun mulMax(a: Long): Long = a * Long.MAX_VALUE
fun mulMin(a: Long): Long = a * Long.MIN_VALUE
fun mulTwoPow32(a: Long): Long = a * 4294967296L
