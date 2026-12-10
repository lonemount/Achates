// achates-fixture
// source: jvm-spec
// feature: JdkIntBitCount
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Integer.bitCount(I)I` (docs/ir-spec.md 7.2 E1), the ones of the 32-bit pattern (-1 is 32).
fun bits(x: Int): Int = Integer.bitCount(x)

fun bitsZero(): Int = Integer.bitCount(0)

fun bitsMin(): Int = Integer.bitCount(Int.MIN_VALUE)

fun bitsMax(): Int = Integer.bitCount(Int.MAX_VALUE)

fun bitsMinusOne(): Int = Integer.bitCount(-1)

fun hamming(a: Int, b: Int): Int = Integer.bitCount(a xor b)

fun parity(x: Int): Int = Integer.bitCount(x) and 1

fun bitCountSingleBits(): Int {
    var s = 0
    for (i in 0 until 32) {
        s += (i + 1) * Integer.bitCount(1 shl i) + (i + 3) * Integer.bitCount((1 shl i) - 1)
    }
    return s
}

fun popSum(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += Integer.bitCount(a[i])
    }
    return s
}
