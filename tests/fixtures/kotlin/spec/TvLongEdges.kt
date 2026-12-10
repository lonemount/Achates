// achates-fixture
// source: jvm-spec
// feature: TvLongEdges
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-long-edges, corner:tv-narrowing

package spec

// Twin of the Java file (M12-F1): the Long operations at their edge values; the count of a shift is an Int, masked with 0x3f.
fun add(a: Long, b: Long): Long = a + b
fun sub(a: Long, b: Long): Long = a - b
fun mul(a: Long, b: Long): Long = a * b
fun neg(a: Long): Long = -a
fun div(a: Long, b: Long): Long = a / b
fun rem(a: Long, b: Long): Long = a % b
fun divM1(a: Long): Long = a / -1L
fun remM1(a: Long): Long = a % -1L
fun and(a: Long, b: Long): Long = a and b
fun or(a: Long, b: Long): Long = a or b
fun xor(a: Long, b: Long): Long = a xor b
fun shl(a: Long, n: Int): Long = a shl n
fun shr(a: Long, n: Int): Long = a shr n
fun ushr(a: Long, n: Int): Long = a ushr n
fun shl64(a: Long): Long = a shl 64
fun shr65(a: Long): Long = a shr 65
fun shlByLong(a: Long, n: Long): Long = a shl n.toInt()
fun l2i(a: Long): Int = a.toInt()
fun i2l(a: Int): Long = a.toLong()
fun i2lUnsigned(a: Int): Long = a.toLong() and 0xFFFFFFFFL
fun lt(a: Long, b: Long): Boolean = a < b
fun le(a: Long, b: Long): Boolean = a <= b
fun gt(a: Long, b: Long): Boolean = a > b
fun ge(a: Long, b: Long): Boolean = a >= b
fun eq(a: Long, b: Long): Boolean = a == b
fun ne(a: Long, b: Long): Boolean = a != b
fun compare(a: Long, b: Long): Int = if (a < b) -1 else if (a == b) 0 else 1
