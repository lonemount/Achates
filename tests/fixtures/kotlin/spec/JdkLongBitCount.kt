// achates-fixture
// source: jvm-spec
// feature: JdkLongBitCount
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Long.bitCount(J)I` (docs/ir-spec.md 7.2 E1), the ones of the 64-bit pattern.
fun bits(x: Long): Int = java.lang.Long.bitCount(x)

fun bitsZero(): Int = java.lang.Long.bitCount(0L)

fun bitsMin(): Int = java.lang.Long.bitCount(Long.MIN_VALUE)

fun bitsMax(): Int = java.lang.Long.bitCount(Long.MAX_VALUE)

fun bitsMinusOne(): Int = java.lang.Long.bitCount(-1L)

fun halves(x: Long): Int = java.lang.Long.bitCount(x ushr 32) + java.lang.Long.bitCount(x and 0xFFFFFFFFL) - java.lang.Long.bitCount(x)

fun hamming(a: Long, b: Long): Int = java.lang.Long.bitCount(a xor b)

fun bitCountSingleBits(): Int {
    var s = 0
    for (i in 0 until 64) {
        s += (i + 1) * java.lang.Long.bitCount(1L shl i) + (i + 3) * java.lang.Long.bitCount((1L shl i) - 1L)
    }
    return s
}

fun popSum(a: LongArray): Int {
    var s = 0
    for (i in a.indices) {
        s += java.lang.Long.bitCount(a[i])
    }
    return s
}
