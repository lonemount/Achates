// achates-fixture
// source: pitfall
// feature: PitShortSignedLoad
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:narrow-cast

package pitfall

// Twin of the Java file. `a[i] < m` compares a Short with an Int; the saload already sign-extended it.
fun loadAt(a: ShortArray, i: Int): Int = a[i].toInt()

fun unsignedAt(a: ShortArray, i: Int): Int = a[i].toInt() and 0xffff

fun isNegative(a: ShortArray, i: Int): Boolean = a[i].toInt() < 0

fun toLong(a: ShortArray, i: Int): Long = a[i].toLong()

fun toLongUnsigned(a: ShortArray, i: Int): Long = a[i].toLong() and 0xffffL

fun ushiftRight(a: ShortArray, i: Int): Int = a[i].toInt() ushr 8

fun ushiftMasked(a: ShortArray, i: Int): Int = (a[i].toInt() and 0xffff) ushr 8

fun highByte(a: ShortArray, i: Int): Int = (a[i].toInt() shr 8) and 0xff

fun sumSigned(a: ShortArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun minSigned(a: ShortArray): Int {
    var m = Int.MAX_VALUE
    var i = 0
    while (i < a.size) {
        if (a[i] < m) {
            m = a[i].toInt()
        }
        i++
    }
    return m
}
