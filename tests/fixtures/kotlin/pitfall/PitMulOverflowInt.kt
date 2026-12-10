// achates-fixture
// source: pitfall
// feature: PitMulOverflowInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int, pitfall:overflow@long

package pitfall

// Twin of the Java file. Pitfall: the Int product wraps to 32 bits. `(a * b).toLong()` widens the wrapped product;
// `a.toLong() * b` widens first and does not wrap. The two Long-valued functions use `lmul` only in the second.
fun mul(a: Int, b: Int): Int = a * b
fun square(a: Int): Int = a * a
fun mulMax(a: Int): Int = a * Int.MAX_VALUE
fun mulMin(a: Int): Int = a * Int.MIN_VALUE
fun widenAfter(a: Int, b: Int): Long = (a * b).toLong()
fun widenBefore(a: Int, b: Int): Long = a.toLong() * b
