// achates-fixture
// source: jvm-spec
// feature: JdkIntNtz
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Integer.numberOfTrailingZeros(I)I` (docs/ir-spec.md 7.2 E1), 32 for 0.
fun ntz(x: Int): Int = Integer.numberOfTrailingZeros(x)

fun ntzZero(): Int = Integer.numberOfTrailingZeros(0)

fun ntzMin(): Int = Integer.numberOfTrailingZeros(Int.MIN_VALUE)

fun ntzMax(): Int = Integer.numberOfTrailingZeros(Int.MAX_VALUE)

fun ntzMinusOne(): Int = Integer.numberOfTrailingZeros(-1)

fun lowestBitIndex(x: Int): Int = if (x == 0) -1 else Integer.numberOfTrailingZeros(x)

fun isPowerOfTwoAt(x: Int, i: Int): Boolean = Integer.numberOfTrailingZeros(x) == i && (x ushr i) == 1

fun ntzSingleBits(): Int {
    var s = 0
    for (i in 0 until 32) {
        s += (i + 1) * Integer.numberOfTrailingZeros(1 shl i)
    }
    return s
}

fun ntzSum(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += Integer.numberOfTrailingZeros(a[i])
    }
    return s
}
