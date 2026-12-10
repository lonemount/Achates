// achates-fixture
// source: jvm-spec
// feature: JdkLongNlz
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Long.numberOfLeadingZeros(J)I` (docs/ir-spec.md 7.2 E1). In Kotlin `Long` is `kotlin.Long`, so the JDK
// class is named in full.
fun nlz(x: Long): Int = java.lang.Long.numberOfLeadingZeros(x)

fun nlzZero(): Int = java.lang.Long.numberOfLeadingZeros(0L)

fun nlzMin(): Int = java.lang.Long.numberOfLeadingZeros(Long.MIN_VALUE)

fun nlzMax(): Int = java.lang.Long.numberOfLeadingZeros(Long.MAX_VALUE)

fun nlzMinusOne(): Int = java.lang.Long.numberOfLeadingZeros(-1L)

fun nlzIntMax(): Int = java.lang.Long.numberOfLeadingZeros(0xFFFFFFFFL)

fun highWordOnly(x: Int): Int = java.lang.Long.numberOfLeadingZeros(x.toLong() shl 32)

fun bitLength(x: Long): Int = 64 - java.lang.Long.numberOfLeadingZeros(x)

fun nlzSingleBits(): Int {
    var s = 0
    for (i in 0 until 64) {
        s += (i + 1) * java.lang.Long.numberOfLeadingZeros(1L shl i)
    }
    return s
}

fun nlzSum(a: LongArray): Int {
    var s = 0
    for (i in a.indices) {
        s += java.lang.Long.numberOfLeadingZeros(a[i])
    }
    return s
}
