// achates-fixture
// source: pitfall
// feature: PitDivMinInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@int

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 idiv): MIN / -1 does not throw; the result is MIN. The Rust `/` panics on it.
fun div(a: Int, b: Int): Int = a / b
fun divByNegOne(a: Int): Int = a / -1
fun minDivBy(b: Int): Int = Int.MIN_VALUE / b
fun divThenNeg(a: Int): Int = -(a / -1)
