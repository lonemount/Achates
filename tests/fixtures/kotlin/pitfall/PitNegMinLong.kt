// achates-fixture
// source: pitfall
// feature: PitNegMinLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@long

package pitfall

// Twin of the Java file. Pitfall: -MIN == MIN for Long.
fun neg(a: Long): Long = -a
fun negNeg(a: Long): Long = -(-a)
fun negMinPlusMin(a: Long): Long = -a + a
fun subFromZero(a: Long): Long = 0L - a
