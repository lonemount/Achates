// achates-fixture
// source: jvm-spec
// feature: ConvI2S
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package spec

// Twin of the Java file: i2s on an Int, on the low word of a Long, after a Char or Byte conversion, after a compound
// assignment, and as a Short return (descriptor S).
fun toShortInt(x: Int): Int = x.toShort().toInt()
fun toShortRet(x: Int): Short = x.toShort()
fun fromLong(x: Long): Int = x.toShort().toInt()
fun viaChar(x: Int): Int = x.toChar().code.toShort().toInt()
fun viaByte(x: Int): Int = x.toByte().toShort().toInt()
fun shiftedDown(x: Int): Int = (x shr 8).toShort().toInt()
fun sumOfTwo(x: Int, y: Int): Int = (x + y).toShort().toInt()
fun compoundAdd(x: Int): Int {
    var s = x.toShort()
    s = (s + 30000).toShort()
    return s.toInt()
}
fun compoundMul(x: Int): Int {
    var s = x.toShort()
    s = (s * 7).toShort()
    return s.toInt()
}
fun wrapMax(): Int {
    var s: Short = 32767
    s++
    return s.toInt()
}
fun toLongFromShort(x: Int): Long = x.toShort().toLong()
