// Reviewer probe for M6-T2f, round 1 (docs/reviews/M6-T2f.md). No fixture marker: run.sh compiles it with the install's kotlinc and
// lifts every method with `achates extract --compiler kotlinc --closure`, the pinned jar on the class path. kotlinc's own shapes for
// UByte/UShort values (KU1's grammar at the narrow widths; KU2's three producers: an i2b/i2s result, a B/S parameter through its
// boundary conversion, a baload/saload result), whose constructor results are B/S values read as I (10g), and a loop whose narrow
// local is carried around; --deep runs the accepted ones against the JVM on 127/128/255/32767/32768/65535 and their negatives.
package review2f

fun incB(x: UByte): UByte = x.inc()
fun decS(x: UShort): UShort = x.dec()
fun addB(x: UByte, y: UByte): UByte = (x + y).toUByte()
fun mulS(x: UShort, y: UShort): UShort = (x * y).toUShort()
fun invB(x: UByte): UByte = x.inv()
fun andS(x: UShort, y: UShort): UShort = x and y
fun xorB(x: UByte, y: UByte): UByte = x xor y
fun orS(x: UShort, y: UShort): UShort = x or y
fun widenB(x: UByte): Int = x.toInt()
fun widenS(x: UShort): Long = x.toLong()
fun signedB(x: UByte): Byte = x.toByte()
fun signedS(x: UShort): Short = x.toShort()
fun fromInt(x: Int): UShort = x.toUShort()
fun fromLong(x: Long): UByte = x.toUByte()
fun sToB(x: UShort): UByte = x.toUByte()
fun bToS(x: UByte): UShort = x.toUShort()
fun bToUL(x: UByte): ULong = x.toULong()
fun cmpB(x: UByte, y: UByte): Boolean = x < y
fun cmpS(x: UShort, y: UShort): Int = x.compareTo(y)
fun divB(x: UByte, y: UByte): UByte = (x / y).toUByte()
fun remS(x: UShort, y: UShort): UShort = (x % y).toUShort()
fun maxB(): UByte = UByte.MAX_VALUE
fun firstB(a: ByteArray): UByte = a[0].toUByte()
fun firstS(a: ShortArray): UShort = a[0].toUShort()
fun inB(x: UByte, lo: UByte, hi: UByte): Boolean = x in lo..hi
fun loopB(n: Int): UByte {
    var b: UByte = 0u
    var i = 0
    while (i < n) {
        b = (b + 251u).toUByte()
        i++
    }
    return b
}
fun loopS(x: UShort): Int {
    var s = x
    var k = 0
    while (s > 1000u) {
        s = (s / 3u).toUShort()
        k++
    }
    return k * 65536 + s.toInt()
}
