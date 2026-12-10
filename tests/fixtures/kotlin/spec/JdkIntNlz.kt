// achates-fixture
// source: jvm-spec
// feature: JdkIntNlz
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Integer.numberOfLeadingZeros(I)I` (docs/ir-spec.md 7.2 E1), called on `java.lang.Integer` directly, not
// through Kotlin's `countLeadingZeroBits`, so the call is the JDK row's.
fun nlz(x: Int): Int = Integer.numberOfLeadingZeros(x)

fun nlzZero(): Int = Integer.numberOfLeadingZeros(0)

fun nlzMin(): Int = Integer.numberOfLeadingZeros(Int.MIN_VALUE)

fun nlzMax(): Int = Integer.numberOfLeadingZeros(Int.MAX_VALUE)

fun nlzMinusOne(): Int = Integer.numberOfLeadingZeros(-1)

fun bitLength(x: Int): Int = 32 - Integer.numberOfLeadingZeros(x)

fun log2Floor(x: Int): Int = 31 - Integer.numberOfLeadingZeros(x)

fun nlzSingleBits(): Int {
    var s = 0
    for (i in 0 until 32) {
        s += (i + 1) * Integer.numberOfLeadingZeros(1 shl i)
    }
    return s
}

fun nlzSum(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += Integer.numberOfLeadingZeros(a[i])
    }
    return s
}
