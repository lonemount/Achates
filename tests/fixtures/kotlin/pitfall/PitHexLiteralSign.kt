// achates-fixture
// source: pitfall
// feature: PitHexLiteralSign
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:hex-literal-sign@int, pitfall:hex-literal-sign@long

package pitfall

// Twin of the Java file, with Kotlin's own rule: a hex literal that does not fit an Int is a Long, so `0xFFFFFFFF` is 4294967295
// and the Java trap does not exist in the source. The Int values Java writes as 0xFFFFFFFF and 0x80000000 are written `-1` and
// `Int.MIN_VALUE` here; the functions that Java writes with the int literal widened to a Long (`x & 0xFFFFFFFF`) are written
// `x and -1L` and `x and Int.MIN_VALUE.toLong()`, which compile to the same constants. A hex literal above Long.MAX_VALUE is an
// error in Kotlin, so 0xFFFFFFFFFFFFFFFFL is `-1L` and 0x8000000000000000L is `Long.MIN_VALUE`.
fun xorAllOnes(x: Int): Int = x xor -1
fun orMin(x: Int): Int = x or Int.MIN_VALUE
fun andMax(x: Int): Int = x and 0x7FFFFFFF
fun addMinLiteral(x: Int): Int = x + Int.MIN_VALUE
fun andIntAllOnes(x: Long): Long = x and -1L
fun andLongLow32(x: Long): Long = x and 0xFFFFFFFFL
fun andIntMin(x: Long): Long = x and Int.MIN_VALUE.toLong()
fun andLongBit31(x: Long): Long = x and 0x80000000L
fun xorLongAllOnes(x: Long): Long = x xor -1L
fun addLongMinLiteral(x: Long): Long = x + Long.MIN_VALUE
fun intAllOnesWidened(): Long = (-1).toLong()
fun longLow32(): Long = 0xFFFFFFFFL
fun intMinWidened(): Long = Int.MIN_VALUE.toLong()
