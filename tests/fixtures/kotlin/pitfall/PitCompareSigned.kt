// achates-fixture
// source: pitfall
// feature: PitCompareSigned
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:compare-signed@int, pitfall:compare-signed@long

package pitfall

// Twin of the Java file: every `Int` and `Long` comparison is signed. In Kotlin `0x80000000` is a `Long`, so the sign bit is
// written as `Int.MIN_VALUE`. `highBitShift` uses `ushr`; `unsignedLess` flips the sign bit of both sides.
fun minLessThan(x: Int): Boolean = Int.MIN_VALUE < x
fun aboveHalf(x: Int): Boolean = x > 0x40000000
fun highBit(x: Int): Boolean = x < 0
fun highBitShift(x: Int): Boolean = (x ushr 31) != 0
fun lessAfterAdd(x: Int): Boolean = x + 1 < x
fun absNeg(x: Int): Int {
    val a = if (x < 0) -x else x
    return if (a < 0) 1 else 0
}
fun unsignedLess(a: Int, b: Int): Boolean = (a xor Int.MIN_VALUE) < (b xor Int.MIN_VALUE)
fun maxAgainstMin(a: Int, b: Int): Boolean = a > b
fun aboveHalfLong(x: Long): Boolean = x > 0x4000000000000000L
fun highBitLong(x: Long): Boolean = x < 0L
fun lessAfterAddLong(x: Long): Boolean = x + 1L < x
fun unsignedLessLong(a: Long, b: Long): Boolean = (a xor Long.MIN_VALUE) < (b xor Long.MIN_VALUE)
fun signedMax(a: Int, b: Int): Int {
    if (a > b) return a
    return b
}
