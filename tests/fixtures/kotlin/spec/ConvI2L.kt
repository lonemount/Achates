// achates-fixture
// source: jvm-spec
// feature: ConvI2L
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: i2l, sign extension. `sumThenWiden` adds in Int (and wraps) before widening; `widenThenSum` widens before
// adding. Kotlin has no implicit widening, so every i2l is a `toLong()`; `widenBoth` adds an Int to a Long with `a.toLong() + b`.
fun widen(x: Int): Long = x.toLong()
fun widenThenSum(a: Int, b: Int): Long = a.toLong() + b
fun sumThenWiden(a: Int, b: Int): Long = (a + b).toLong()
fun mulWide(a: Int, b: Int): Long = a.toLong() * b
fun mulNarrow(a: Int, b: Int): Long = (a * b).toLong()
fun negWiden(a: Int): Long = -a.toLong()
fun widenShift(a: Int): Long = a.toLong() shl 32
fun widenMask(a: Int): Long = a.toLong() and 0xFFFFFFFFL
fun widenBoth(a: Int, b: Long): Long = a + b
