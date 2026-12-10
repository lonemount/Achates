// achates-fixture
// source: jvm-spec
// feature: JdkArraysCopyOf
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: growI
// bound: n in -3..40
// method: growJ
// bound: n in -3..40
// method: growB
// bound: n in -3..40
// method: growS
// bound: n in -3..40
// method: growC
// bound: n in -3..40
// method: growZ
// bound: n in -3..40
// method: lengthOf
// bound: n in -3..40
// method: growThenSet
// bound: n in -3..40
// method: independent
// bound: n in -3..40
// method: rowCopy
// bound: n in -3..40
// method: copyEqual
// method: copyEmpty
// method: copyNegative
// method: copyMinInt

package spec

// Twin of the Java file: `java.util.Arrays.copyOf(T[], int)` for the six primitive element types (docs/ir-spec.md 7.2 E1). The result
// of the Java call is a platform type, so kotlinc tests it with `Intrinsics.checkNotNullExpressionValue`, which the lifter reads as
// a `check.nonnull` (L29). Kotlin's `IntArray.copyOf(n)` is a different, standard-library call and is not used.
fun growI(a: IntArray, n: Int): IntArray = java.util.Arrays.copyOf(a, n)

fun growJ(a: LongArray, n: Int): LongArray = java.util.Arrays.copyOf(a, n)

fun growB(a: ByteArray, n: Int): ByteArray = java.util.Arrays.copyOf(a, n)

fun growS(a: ShortArray, n: Int): ShortArray = java.util.Arrays.copyOf(a, n)

fun growC(a: CharArray, n: Int): CharArray = java.util.Arrays.copyOf(a, n)

fun growZ(a: BooleanArray, n: Int): BooleanArray = java.util.Arrays.copyOf(a, n)

fun lengthOf(a: IntArray, n: Int): Int = java.util.Arrays.copyOf(a, n).size

fun growThenSet(a: IntArray, n: Int): IntArray {
    val r = java.util.Arrays.copyOf(a, n)
    r[0] = 7
    return r
}

fun independent(a: IntArray, n: Int): Int {
    val r = java.util.Arrays.copyOf(a, n)
    if (r.size > 0 && a.size > 0) {
        r[0] = a[0] + 1
    }
    return if (a.size > 0) a[0] else -1
}

fun rowCopy(m: Array<IntArray>, n: Int): IntArray = java.util.Arrays.copyOf(m[0], n)

fun copyEqual(a: IntArray): IntArray {
    val r = java.util.Arrays.copyOf(a, a.size)
    if (r.size > 0) {
        r[0] = r[0] + 1
    }
    return r
}

fun copyEmpty(a: IntArray): IntArray = java.util.Arrays.copyOf(a, 0)

fun copyNegative(a: IntArray): IntArray = java.util.Arrays.copyOf(a, -1)

fun copyMinInt(a: LongArray): LongArray = java.util.Arrays.copyOf(a, Int.MIN_VALUE)
