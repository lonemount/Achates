// achates-fixture
// source: pitfall
// feature: PitByteCompare
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes

package pitfall

// Twin of the Java file. Kotlin does not let a Byte meet the Int literal 0x80 (it does not fit), so the comparisons with
// 128 and 255 widen the byte by hand: `b.toInt() == 0x80`, never true, as in Java.
fun eq128(b: Byte): Boolean = b.toInt() == 0x80

fun eq128Masked(b: Byte): Boolean = (b.toInt() and 0xff) == 0x80

fun eqMinus128(b: Byte): Boolean = b.toInt() == -128

fun eq255(b: Byte): Boolean = b.toInt() == 0xff

fun eqCastFF(b: Byte): Boolean = b == 0xff.toByte()

fun positive(b: Byte): Boolean = b.toInt() > 0

fun atLeastHalf(b: Byte): Boolean = (b.toInt() and 0xff) >= 0x80

fun less(a: Byte, b: Byte): Boolean = a.toInt() < b.toInt()

fun lessUnsigned(a: Byte, b: Byte): Boolean = (a.toInt() and 0xff) < (b.toInt() and 0xff)

fun compare(a: Byte, b: Byte): Int = if (a < b) -1 else if (a == b) 0 else 1

fun compareUnsigned(a: Byte, b: Byte): Int {
    val x = a.toInt() and 0xff
    val y = b.toInt() and 0xff
    return if (x < y) -1 else if (x == y) 0 else 1
}

fun sameBit(a: ByteArray, i: Int, j: Int): Boolean = a[i] == a[j]
