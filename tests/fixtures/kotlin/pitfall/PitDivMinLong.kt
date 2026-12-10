// achates-fixture
// source: pitfall
// feature: PitDivMinLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@long

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 ldiv): MIN / -1 does not throw; the result is MIN.
fun div(a: Long, b: Long): Long = a / b
fun divByNegOne(a: Long): Long = a / -1L
fun minDivBy(b: Long): Long = Long.MIN_VALUE / b
fun divThenNeg(a: Long): Long = -(a / -1L)
