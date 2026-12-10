// achates-fixture
// source: jvm-spec
// feature: IntBitwise
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: iand, ior, ixor on Int, and `inv()` (kotlinc emits ixor with -1). Constant masks include one with the sign
// bit set, written as Int.MIN_VALUE since the hex literal 0x80000000 is a Long in Kotlin.
fun and(a: Int, b: Int): Int = a and b
fun or(a: Int, b: Int): Int = a or b
fun xor(a: Int, b: Int): Int = a xor b
fun not(a: Int): Int = a.inv()
fun andNot(a: Int, b: Int): Int = a and b.inv()
fun maskLow(a: Int): Int = a and 0xFF
fun maskSign(a: Int): Int = a and Int.MIN_VALUE
fun setBit(a: Int): Int = a or 0x40000000
fun mixed(a: Int, b: Int, c: Int): Int = (a and b) or (a.inv() and c) xor (b or c)
