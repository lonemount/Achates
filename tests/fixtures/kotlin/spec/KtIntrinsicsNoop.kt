// achates-fixture
// source: jvm-spec
// feature: KtIntrinsicsNoop
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params

package spec

// kotlinc starts every public function with `Intrinsics.checkNotNullParameter(p, "p")` for each parameter of a non-null
// reference type, in the order of the parameters (L29 of docs/ir-spec.md: a `check.nonnull` of the parameter, no call, no
// `UNKNOWN_EXTERNAL`). Under the assumption `nonnull(p)` it is a no-op for the checker, so every method here is ACCEPT, and the
// model must behave as the JVM: the same results, the same writes. The check is there also when the parameter is not used
// (`ignored`), and for a parameter that is not an array of primitives (`cell`: an `Array<IntArray>`). A `private` function has
// no such call (`privateFirst` is the one method here without it; it is judged like the others). The model never meets a
// null argument: the generator gives none for a `nonnull(p)` parameter (docs/value-format.md section 12).
fun firstInt(a: IntArray): Int = a[0]

fun firstLong(a: LongArray): Long = a[0]

fun firstByte(a: ByteArray): Int = a[0].toInt()

fun firstShort(a: ShortArray): Int = a[0].toInt()

fun firstChar(a: CharArray): Int = a[0].code

fun firstBool(a: BooleanArray): Boolean = a[0]

fun ignored(a: IntArray): Int = 7

fun ignoredTwo(a: IntArray, b: LongArray): Int = 11

fun lengthOnly(a: IntArray): Int = a.size

fun twoArrays(a: IntArray, b: IntArray): Int {
    if (a.size == 0 || b.size == 0) {
        return -1
    }
    return a[0] + b[0]
}

fun mixed(x: Int, a: IntArray, y: Long, b: LongArray): Long = x + a[0] + y + b[0]

fun setFirst(a: IntArray, v: Int) {
    a[0] = v
}

fun setFirstLong(a: LongArray, v: Long) {
    a[0] = v
}

fun setFirstByte(a: ByteArray, v: Int) {
    a[0] = v.toByte()
}

fun cell(m: Array<IntArray>, i: Int, j: Int): Int = m[i][j]

fun setCell(m: Array<IntArray>, i: Int, j: Int, v: Int) {
    m[i][j] = v
}

private fun privateFirst(a: IntArray): Int = a[0]

fun sumFirst(a: IntArray, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += a[i]
        i++
    }
    return s
}
