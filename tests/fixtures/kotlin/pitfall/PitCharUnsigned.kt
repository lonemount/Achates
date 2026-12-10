// achates-fixture
// source: pitfall
// feature: PitCharUnsigned
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package pitfall

// Twin of the Java file. A Char is read through `code`, which is the int the JVM holds; `(-1).toChar()` is i2c of -1.
fun castMinusOne(): Int = (-1).toChar().code

fun minusOneChar(): Char = (-1).toChar()

fun fromInt(x: Int): Int = x.toChar().code

fun fromNegByte(b: Byte): Int = b.toInt().toChar().code

fun fromShort(s: Short): Int = s.toInt().toChar().code

fun neverNegative(c: Char): Boolean = c.code < 0

fun aboveHalf(c: Char): Boolean = c.code > 0x7fff

fun loadAt(a: CharArray, i: Int): Int = a[i].code

fun loadNegative(a: CharArray, i: Int): Boolean = a[i].code < 0

fun toLong(a: CharArray, i: Int): Long = a[i].code.toLong()

fun castToLong(x: Int): Long = x.toChar().code.toLong()

fun shiftRight(a: CharArray, i: Int): Int = a[i].code shr 8

fun sum(a: CharArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i].code
        i++
    }
    return s
}
