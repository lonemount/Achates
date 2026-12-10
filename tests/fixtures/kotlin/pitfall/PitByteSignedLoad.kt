// achates-fixture
// source: pitfall
// feature: PitByteSignedLoad
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, corner:byte-array-load

package pitfall

// Twin of the Java file. `a[i] > m` compares a Byte with an Int; kotlinc widens the byte (baload already sign-extended it).
fun loadAt(a: ByteArray, i: Int): Int = a[i].toInt()

fun unsignedAt(a: ByteArray, i: Int): Int = a[i].toInt() and 0xff

fun isNegative(a: ByteArray, i: Int): Boolean = a[i].toInt() < 0

fun toLong(a: ByteArray, i: Int): Long = a[i].toLong()

fun toLongUnsigned(a: ByteArray, i: Int): Long = a[i].toLong() and 0xffL

fun shiftRight(a: ByteArray, i: Int): Int = a[i].toInt() shr 4

fun ushiftRight(a: ByteArray, i: Int): Int = a[i].toInt() ushr 4

fun ushiftMasked(a: ByteArray, i: Int): Int = (a[i].toInt() and 0xff) ushr 4

fun highNibble(a: ByteArray, i: Int): Int = (a[i].toInt() shr 4) and 0xf

fun sumSigned(a: ByteArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun maxSigned(a: ByteArray): Int {
    var m = Int.MIN_VALUE
    var i = 0
    while (i < a.size) {
        if (a[i] > m) {
            m = a[i].toInt()
        }
        i++
    }
    return m
}
