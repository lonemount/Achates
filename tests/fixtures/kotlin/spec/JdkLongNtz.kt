// achates-fixture
// source: jvm-spec
// feature: JdkLongNtz
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Long.numberOfTrailingZeros(J)I` (docs/ir-spec.md 7.2 E1), 64 for 0.
fun ntz(x: Long): Int = java.lang.Long.numberOfTrailingZeros(x)

fun ntzZero(): Int = java.lang.Long.numberOfTrailingZeros(0L)

fun ntzMin(): Int = java.lang.Long.numberOfTrailingZeros(Long.MIN_VALUE)

fun ntzMax(): Int = java.lang.Long.numberOfTrailingZeros(Long.MAX_VALUE)

fun ntzMinusOne(): Int = java.lang.Long.numberOfTrailingZeros(-1L)

fun lowWordZero(x: Int): Int = java.lang.Long.numberOfTrailingZeros(x.toLong() shl 32)

fun lowestBitIndex(x: Long): Int = if (x == 0L) -1 else java.lang.Long.numberOfTrailingZeros(x)

fun ntzSingleBits(): Int {
    var s = 0
    for (i in 0 until 64) {
        s += (i + 1) * java.lang.Long.numberOfTrailingZeros(1L shl i)
    }
    return s
}

fun ntzSum(a: LongArray): Int {
    var s = 0
    for (i in a.indices) {
        s += java.lang.Long.numberOfTrailingZeros(a[i])
    }
    return s
}
