// achates-fixture
// source: pitfall
// feature: PitNegMinInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall

// Twin of the Java file. Pitfall: -MIN == MIN for Int, so negation is not an involution on the whole range and has no positive
// result at MIN.
fun neg(a: Int): Int = -a
fun negNeg(a: Int): Int = -(-a)
fun negMinPlusMin(a: Int): Int = -a + a
fun subFromZero(a: Int): Int = 0 - a
