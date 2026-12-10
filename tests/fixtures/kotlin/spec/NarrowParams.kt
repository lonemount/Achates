// achates-fixture
// source: jvm-spec
// feature: NarrowParams
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:char-width

package spec

// Twin of the Java file: Byte, Short and Char as parameters and returns (descriptors B, S and C). In the body they are ints, and
// the model assumes each argument is in the range of its type (`in_range`).
fun passByte(b: Byte): Byte = b
fun passShort(s: Short): Short = s
fun passChar(c: Char): Char = c
fun widenByte(b: Byte): Int = b.toInt()
fun widenShort(s: Short): Int = s.toInt()
fun widenChar(c: Char): Int = c.code
fun widenByteToLong(b: Byte): Long = b.toLong()
fun widenCharToLong(c: Char): Long = c.code.toLong()
fun mix(b: Byte, s: Short, c: Char): Int = b + s + c.code
fun addBytes(a: Byte, b: Byte): Byte = (a + b).toByte()
fun addShorts(a: Short, b: Short): Short = (a + b).toShort()
fun nextChar(c: Char): Char = c + 1
fun negate(b: Byte): Byte = (-b).toByte()
fun fromByte(b: Byte): Char = b.toInt().toChar()
fun fromChar(c: Char): Byte = c.code.toByte()
fun isUpper(c: Char): Boolean = c >= 'A' && c <= 'Z'
fun compareBytes(a: Byte, b: Byte): Int = if (a < b) -1 else if (a == b) 0 else 1
fun layout(b: Byte, c: Char, l: Long, s: Short, i: Int): Int = b + c.code + l.toInt() + s + i
