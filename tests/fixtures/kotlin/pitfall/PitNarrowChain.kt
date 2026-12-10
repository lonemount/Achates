// achates-fixture
// source: pitfall
// feature: PitNarrowChain
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes, pitfall:char-width

package pitfall

// Twin of the Java file. Kotlin has no direct Char-to-Short or Char-to-Byte conversion that is not deprecated, so each chain goes
// through `code` (an Int) as the JVM does: `x.toChar().code.toShort().toByte()` is i2c, i2s, i2b.
fun byteShortChar(x: Int): Int = x.toChar().code.toShort().toByte().toInt()

fun charShortByte(x: Int): Int = x.toByte().toShort().toInt().toChar().code

fun shortChar(x: Int): Int = x.toChar().code.toShort().toInt()

fun charByte(x: Int): Int = x.toByte().toInt().toChar().code

fun byteOfLong(v: Long): Int = v.toByte().toInt()

fun shortOfLong(v: Long): Int = v.toShort().toInt()

fun charOfLong(v: Long): Int = v.toInt().toChar().code

fun intOfLongOfInt(x: Int): Int = x.toLong().toInt()

fun byteOfShort(s: Short): Byte = s.toByte()

fun charOfByte(b: Byte): Char = b.toInt().toChar()

fun shortOfChar(c: Char): Short = c.code.toShort()

fun charOfShort(s: Short): Char = s.toInt().toChar()

fun byteOfChar(c: Char): Int = c.code.toByte().toInt()

fun widenNarrowWiden(x: Int): Long = x.toByte().toLong()
