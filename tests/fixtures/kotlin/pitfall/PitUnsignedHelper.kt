// achates-fixture
// source: pitfall
// feature: PitUnsignedHelper
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:unsigned-helper@int, pitfall:unsigned-helper@long, pitfall:compare-signed@int, pitfall:compare-signed@long

package pitfall

// The Kotlin twin of the Java file: unsigned compare, quotient and remainder written as `Int` and `Long` arithmetic (`xor Int.MIN_VALUE`,
// `toLong() and 0xFFFFFFFFL`, a shift-and-correct 64-bit division), with no unsigned type and no call, so every method is ACCEPT
// and the model must be exact for values with the high bit set.
fun cmpInt(a: Int, b: Int): Int {
    val x = a xor Int.MIN_VALUE
    val y = b xor Int.MIN_VALUE
    return if (x < y) -1 else if (x == y) 0 else 1
}

fun ltInt(a: Int, b: Int): Boolean = (a xor Int.MIN_VALUE) < (b xor Int.MIN_VALUE)

fun divInt(a: Int, b: Int): Int = ((a.toLong() and 0xFFFFFFFFL) / (b.toLong() and 0xFFFFFFFFL)).toInt()

fun remInt(a: Int, b: Int): Int = ((a.toLong() and 0xFFFFFFFFL) % (b.toLong() and 0xFFFFFFFFL)).toInt()

fun toLong(a: Int): Long = a.toLong() and 0xFFFFFFFFL

fun cmpLong(a: Long, b: Long): Int {
    val x = a xor Long.MIN_VALUE
    val y = b xor Long.MIN_VALUE
    return if (x < y) -1 else if (x == y) 0 else 1
}

fun divLong(a: Long, b: Long): Long {
    if (b < 0) {
        return if (cmpLong(a, b) < 0) 0L else 1L
    }
    if (a >= 0) {
        return a / b
    }
    val q = ((a ushr 1) / b) shl 1
    val r = a - q * b
    return if (cmpLong(r, b) >= 0) q + 1 else q
}

fun remLong(a: Long, b: Long): Long = a - divLong(a, b) * b

fun clampInt(a: Int): Int = if (cmpInt(a, 255) > 0) 255 else a
