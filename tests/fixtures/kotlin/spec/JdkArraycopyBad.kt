// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyBad
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `System.arraycopy` calls that fail with `ArrayIndexOutOfBoundsException` (bad positions, lengths, sums that
// overflow `Int`), and with `NullPointerException` for a `null` array, tested before the ranges. A Kotlin `IntArray?` is
// a plain `int[]` that may be `null`; the Java parameter type of `arraycopy` is `Object`, so the call compiles.
fun copyAny(a: IntArray, sp: Int, b: IntArray, dp: Int, n: Int) {
    System.arraycopy(a, sp, b, dp, n)
}

fun negSrcPos(a: IntArray, b: IntArray) {
    System.arraycopy(a, -1, b, 0, 1)
}

fun negDstPos(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, -1, 1)
}

fun negLength(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, -1)
}

fun srcPastEnd(a: IntArray, b: IntArray) {
    System.arraycopy(a, a.size, b, 0, 1)
}

fun dstPastEnd(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, b.size, 1)
}

fun srcTooShort(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, a.size + 1)
}

fun dstTooShort(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, b.size + 1)
}

fun sumOverflowSrc(a: IntArray, b: IntArray) {
    System.arraycopy(a, Int.MAX_VALUE, b, 0, 2)
}

fun sumOverflowDst(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, Int.MAX_VALUE, 2)
}

fun lengthMax(a: IntArray, b: IntArray) {
    System.arraycopy(a, 1, b, 1, Int.MAX_VALUE)
}

fun positionMin(a: IntArray, b: IntArray) {
    System.arraycopy(a, Int.MIN_VALUE, b, 0, 0)
}

fun zeroLenBadSrc(a: IntArray, b: IntArray) {
    System.arraycopy(a, -1, b, 0, 0)
}

fun zeroLenBadDst(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, b.size + 1, 0)
}

fun zeroLenBeyond(a: LongArray, b: LongArray) {
    System.arraycopy(a, a.size + 1, b, 0, 0)
}

fun nullSrc(b: IntArray) {
    val a: IntArray? = null
    System.arraycopy(a, 0, b, 0, 1)
}

fun nullDst(a: LongArray) {
    System.arraycopy(a, 0, null, 0, 1)
}

fun nullBeforeRange(b: ByteArray) {
    val a: ByteArray? = null
    System.arraycopy(a, -1, b, -1, -1)
}

fun badBytes(a: ByteArray, b: ByteArray) {
    System.arraycopy(a, 0, b, 1, b.size)
}
