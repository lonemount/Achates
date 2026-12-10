// achates-fixture
// source: jvm-spec
// feature: ConvI2B
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package spec

// Twin of the Java file: i2b on an Int, on the low word of a Long (l2i then i2b), after a Short or Char conversion, after a
// compound assignment, and as a Byte return (descriptor B).
fun toByteInt(x: Int): Int = x.toByte().toInt()
fun toByteRet(x: Int): Byte = x.toByte()
fun fromLong(x: Long): Int = x.toByte().toInt()
fun viaShort(x: Int): Int = x.toShort().toByte().toInt()
fun viaChar(x: Int): Int = x.toChar().code.toByte().toInt()
fun byteThenChar(x: Int): Int = x.toByte().toInt().toChar().code
fun product(x: Int, y: Int): Int = (x * y).toByte().toInt()
fun shifted(x: Int): Int = (x shl 5).toByte().toInt()
fun compoundAdd(x: Int): Int {
    var b = x.toByte()
    b = (b + 100).toByte()
    return b.toInt()
}
fun incTwice(x: Int): Int {
    var b = x.toByte()
    b++
    b++
    return b.toInt()
}
fun wrapMax(): Int {
    var b: Byte = 127
    b++
    return b.toInt()
}
fun toLongFromByte(x: Int): Long = x.toByte().toLong()
