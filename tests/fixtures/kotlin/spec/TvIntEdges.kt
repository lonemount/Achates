// achates-fixture
// source: jvm-spec
// feature: TvIntEdges
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-int-edges, corner:tv-narrowing

package spec

// Twin of the Java file (M12-F1): the Int operations at their edge values. `shl`, `shr` and `ushr` mask the count with 0x1f as the JVM does.
fun add(a: Int, b: Int): Int = a + b
fun sub(a: Int, b: Int): Int = a - b
fun mul(a: Int, b: Int): Int = a * b
fun neg(a: Int): Int = -a
fun div(a: Int, b: Int): Int = a / b
fun rem(a: Int, b: Int): Int = a % b
fun divM1(a: Int): Int = a / -1
fun remM1(a: Int): Int = a % -1
fun and(a: Int, b: Int): Int = a and b
fun or(a: Int, b: Int): Int = a or b
fun xor(a: Int, b: Int): Int = a xor b
fun not(a: Int): Int = a.inv()
fun shl(a: Int, n: Int): Int = a shl n
fun shr(a: Int, n: Int): Int = a shr n
fun ushr(a: Int, n: Int): Int = a ushr n
fun shl32(a: Int): Int = a shl 32
fun shr33(a: Int): Int = a shr 33
fun ushr31(a: Int): Int = a ushr 31
fun toByte(a: Int): Int = a.toByte().toInt()
fun toShort(a: Int): Int = a.toShort().toInt()
fun toChar(a: Int): Int = a.toChar().code
fun retByte(a: Int): Byte = a.toByte()
fun retShort(a: Int): Short = a.toShort()
fun retChar(a: Int): Char = a.toChar()
fun charUnsigned(c: Char): Int = c.code
fun charMax(c: Char): Int = c.code + 1
fun byteSigned(b: Byte): Int = b.toInt()
fun cmpLt(a: Int, b: Int): Boolean = a < b
fun cmpGe(a: Int, b: Int): Boolean = a >= b
fun cmpEq(a: Int, b: Int): Boolean = a == b
fun absMin(a: Int): Int = if (a < 0) -a else a
