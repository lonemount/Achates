// achates-fixture
// source: jvm-spec
// feature: ConvI2C
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package spec

// Twin of the Java file: i2c on an Int, on the low word of a Long, after a Byte or Short conversion, after a compound
// assignment, and as a Char return (descriptor C). `Long.toChar()` is deprecated, so the long goes through `toInt()`.
fun toCharInt(x: Int): Int = x.toChar().code
fun toCharRet(x: Int): Char = x.toChar()
fun fromLong(x: Long): Int = x.toInt().toChar().code
fun byteToChar(x: Int): Int = x.toByte().toInt().toChar().code
fun shortToChar(x: Int): Int = x.toShort().toInt().toChar().code
fun minusOne(): Int = (-1).toChar().code
fun compoundAdd(x: Int): Int {
    var c = x.toChar()
    c += 1
    return c.code
}
fun incMax(): Int {
    var c = 65535.toChar()
    c++
    return c.code
}
fun decZero(): Int {
    var c = 0.toChar()
    c--
    return c.code
}
fun sumNoNarrow(x: Int, y: Int): Int = x.toChar().code + y.toChar().code
fun toLongFromChar(x: Int): Long = x.toChar().code.toLong()
