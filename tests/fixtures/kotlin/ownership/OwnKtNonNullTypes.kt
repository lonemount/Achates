// achates-fixture
// source: ownership-rule
// feature: OwnKtNonNullTypes
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:callee-models
// method: sumTwo
// method: addInto
// method: rowSum
// method: setRowCell
// method: duplicate
// method: totalOfCopy

package ownership

// Non-null types throughout: every array parameter has the type `IntArray` or `Array<IntArray>`, so kotlinc starts each function
// with `Intrinsics.checkNotNullParameter` for each of them, which the IR reads as `check.nonnull` (docs/ir-spec.md L29) and the
// checker takes as a no-op under `nonnull(p)` (docs/ownership.md section 6, `nonnull-params`). Nothing here tests for `null`,
// stores one or passes one. `duplicate` builds a fresh copy and returns it; `totalOfCopy` calls it, and the callee has a model.
fun sumTwo(a: IntArray, b: IntArray): Int {
    var s = 0
    for (x in a) s += x
    for (y in b) s += y
    return s
}

fun addInto(dst: IntArray, src: IntArray) {
    var i = 0
    while (i < dst.size && i < src.size) {
        dst[i] = dst[i] + src[i]
        i++
    }
}

fun rowSum(m: Array<IntArray>, i: Int): Int {
    var s = 0
    for (x in m[i]) s += x
    return s
}

fun setRowCell(m: Array<IntArray>, i: Int, j: Int, v: Int) {
    m[i][j] = v
}

fun duplicate(a: IntArray): IntArray {
    val r = IntArray(a.size)
    var i = 0
    while (i < a.size) {
        r[i] = a[i]
        i++
    }
    return r
}

fun totalOfCopy(a: IntArray): Int {
    val c = duplicate(a)
    var s = 0
    for (x in c) s += x
    return s
}
