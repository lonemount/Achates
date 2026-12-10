// achates-fixture
// source: pitfall
// feature: PitAddOverflowLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall

// Twin of the Java file. Pitfall: Long addition wraps modulo 2^64.
fun add(a: Long, b: Long): Long = a + b
fun addOne(a: Long): Long = a + 1L
fun addMax(a: Long): Long = a + Long.MAX_VALUE
fun addMin(a: Long): Long = a + Long.MIN_VALUE
fun sum3(a: Long, b: Long, c: Long): Long = a + b + c
