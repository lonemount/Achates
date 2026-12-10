// achates-fixture
// source: pitfall
// feature: PitIntToLongSign
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:sign-extension@int, pitfall:sign-extension@long

package pitfall

// Twin of the Java file. Pitfall: `toLong()` of an Int sign-extends (`i2l`). `x.toLong() and 0xFFFFFFFFL` recovers the unsigned
// value of an Int; `x.toLong() and -1L` (what Java's `0xFFFFFFFF` literal means) does not. Kotlin has no implicit widening, so
// `widen`, `addWidened` and the like write each `toLong()`.
fun widen(x: Int): Long = x.toLong()
fun widenCast(x: Int): Long = x.toLong()
fun unsigned(x: Int): Long = x.toLong() and 0xFFFFFFFFL
fun notUnsigned(x: Int): Long = x.toLong() and -1L
fun widenShifted(x: Int): Long = x.toLong() shl 32
fun shiftedThenWidened(x: Int): Long = (x shl 16).toLong()
fun addWidened(x: Int, y: Long): Long = x.toLong() + y
fun mulWidened(x: Int, y: Long): Long = x.toLong() * y
fun sumOfInts(a: Int, b: Int): Long = a.toLong() + b.toLong()
fun sumOfIntsWrapped(a: Int, b: Int): Long = (a + b).toLong()
