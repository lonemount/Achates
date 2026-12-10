// achates-fixture
// source: jvm-spec
// feature: JdkArraysFill
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: fillI
// method: fillJ
// method: fillB
// method: fillS
// method: fillC
// method: fillZ
// method: fillByteMax
// method: fillByteMin
// method: fillShortMin
// method: fillCharMax
// method: fillLongMin
// method: fillTrue
// method: fillThenSum
// method: fillTwice
// method: fillFresh
// bound: n in -3..40
// method: rangeI
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([IIII)V
// evidence: none
// method: rangeJ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([JIIJ)V
// evidence: none
// method: rangeB
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BIIB)V
// evidence: none
// method: rangeS
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([SIIS)V
// evidence: none
// method: rangeC
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CIIC)V
// evidence: none
// method: rangeZ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZIIZ)V
// evidence: none

package spec

// Twin of the Java file: `java.util.Arrays.fill`, the whole-array form of each of the six primitive element types (rows of the table,
// docs/ir-spec.md 7.2 E1) and the range form (`fill(T[], int, int, T)`), which is not a row (its range check is outside E3's grammar)
// and whose callers are `UNKNOWN_EXTERNAL`. The Java static is named in full: Kotlin's `IntArray.fill` is a standard-library function,
// not this call.
fun fillI(a: IntArray, v: Int) {
    java.util.Arrays.fill(a, v)
}

fun fillJ(a: LongArray, v: Long) {
    java.util.Arrays.fill(a, v)
}

fun fillB(a: ByteArray, v: Byte) {
    java.util.Arrays.fill(a, v)
}

fun fillS(a: ShortArray, v: Short) {
    java.util.Arrays.fill(a, v)
}

fun fillC(a: CharArray, v: Char) {
    java.util.Arrays.fill(a, v)
}

fun fillZ(a: BooleanArray, v: Boolean) {
    java.util.Arrays.fill(a, v)
}

fun fillByteMax(a: ByteArray) {
    java.util.Arrays.fill(a, Byte.MAX_VALUE)
}

fun fillByteMin(a: ByteArray) {
    java.util.Arrays.fill(a, Byte.MIN_VALUE)
}

fun fillShortMin(a: ShortArray) {
    java.util.Arrays.fill(a, Short.MIN_VALUE)
}

fun fillCharMax(a: CharArray) {
    java.util.Arrays.fill(a, Char.MAX_VALUE)
}

fun fillLongMin(a: LongArray) {
    java.util.Arrays.fill(a, Long.MIN_VALUE)
}

fun fillTrue(a: BooleanArray) {
    java.util.Arrays.fill(a, true)
}

fun fillThenSum(a: IntArray, v: Int): Int {
    java.util.Arrays.fill(a, v)
    var s = a.size
    for (i in a.indices) {
        s += a[i]
    }
    return s
}

fun fillTwice(a: IntArray, v: Int, w: Int): Int {
    java.util.Arrays.fill(a, v)
    java.util.Arrays.fill(a, w)
    return if (a.size == 0) 0 else a[0]
}

fun fillFresh(n: Int, v: Int): IntArray {
    val t = IntArray(n)
    java.util.Arrays.fill(t, v)
    return t
}

fun rangeI(a: IntArray, from: Int, to: Int, v: Int) {
    java.util.Arrays.fill(a, from, to, v)
}

fun rangeJ(a: LongArray, from: Int, to: Int, v: Long) {
    java.util.Arrays.fill(a, from, to, v)
}

fun rangeB(a: ByteArray, from: Int, to: Int, v: Byte) {
    java.util.Arrays.fill(a, from, to, v)
}

fun rangeS(a: ShortArray, from: Int, to: Int, v: Short) {
    java.util.Arrays.fill(a, from, to, v)
}

fun rangeC(a: CharArray, from: Int, to: Int, v: Char) {
    java.util.Arrays.fill(a, from, to, v)
}

fun rangeZ(a: BooleanArray, from: Int, to: Int, v: Boolean) {
    java.util.Arrays.fill(a, from, to, v)
}
