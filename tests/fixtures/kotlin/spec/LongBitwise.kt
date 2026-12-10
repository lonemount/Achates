// achates-fixture
// source: jvm-spec
// feature: LongBitwise
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: land, lor, lxor on Long, and `inv()`. The masks are Long constants (ldc2_w); `andInt`, `orInt` and `xorInt`
// take an Int operand that is widened first (`toLong()`, which is i2l, then the operation). The literal 0xFFFFFFFF00000000L does not
// fit a Kotlin Long, so `maskHigh32` writes -4294967296L, the same value.
fun and(a: Long, b: Long): Long = a and b
fun or(a: Long, b: Long): Long = a or b
fun xor(a: Long, b: Long): Long = a xor b
fun not(a: Long): Long = a.inv()
fun andNot(a: Long, b: Long): Long = a and b.inv()
fun maskLow32(a: Long): Long = a and 0xFFFFFFFFL
fun maskHigh32(a: Long): Long = a and -4294967296L
fun setSign(a: Long): Long = a or Long.MIN_VALUE
fun andInt(a: Long, b: Int): Long = a and b.toLong()
fun orInt(a: Int, b: Long): Long = a.toLong() or b
fun xorInt(a: Long, b: Int): Long = a xor b.toLong()
fun mixed(a: Long, b: Long, c: Long): Long = (a and b) or (a.inv() and c) xor (b or c)
