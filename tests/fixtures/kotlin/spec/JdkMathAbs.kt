// achates-fixture
// source: jvm-spec
// feature: JdkMathAbs
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Math.abs(I)I` and `Math.abs(J)J` of the JDK table (docs/ir-spec.md 7.2 E1), called as `java.lang.Math.abs`
// (Kotlin's default import of `java.lang`), with `abs(MIN) = MIN` at both widths.
fun absI(x: Int): Int = Math.abs(x)

fun absJ(x: Long): Long = Math.abs(x)

fun absOfMinInt(): Int = Math.abs(Int.MIN_VALUE)

fun absOfMinLong(): Long = Math.abs(Long.MIN_VALUE)

fun absNegative(x: Int): Boolean = Math.abs(x) < 0

fun absNegativeLong(x: Long): Boolean = Math.abs(x) < 0L

fun absDiff(a: Int, b: Int): Int = Math.abs(a - b)

fun absDiffLong(a: Long, b: Long): Long = Math.abs(a - b)

fun absTwice(x: Int): Int = Math.abs(Math.abs(x))

fun absOfNarrowed(x: Int): Long = Math.abs(x.toLong())

fun absSum(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += Math.abs(a[i])
    }
    return s
}

fun absSumLong(a: LongArray): Long {
    var s = 0L
    for (i in a.indices) {
        s += Math.abs(a[i])
    }
    return s
}
