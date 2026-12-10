// achates-fixture
// source: jvm-spec
// feature: TvKtNullable
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-kt-nullable, rule:nonnull-params
// method: lenOr
// method: firstOr
// method: sumOrZero
// method: isMissing
// method: orEmpty
// method: nullCell
// method: Cell#orZero()I

package spec

// Kotlin (M12-F1): a nullable parameter passed null and non-null (docs/ir-spec.md 3.2.2 `nullcmp`; docs/fixture-format.md 9.1 gives a nullable
// parameter null and populated values in turn). A nullable `IntArray?` is a possibly-null array, tested before it is used; `?.` and `?:` are
// `ifnull` and a branch. `orEmpty` returns a fresh array on the null path and a copy on the other (the parameter itself is never returned).
fun lenOr(a: IntArray?): Int = if (a == null) -1 else a.size
fun firstOr(a: IntArray?, d: Int): Int = if (a != null && a.size > 0) a[0] else d
fun sumOrZero(a: IntArray?): Int {
    if (a == null) return 0
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}
fun isMissing(a: IntArray?): Boolean = a == null
fun orEmpty(a: IntArray?): IntArray {
    val r = IntArray(if (a == null) 0 else a.size)
    var i = 0
    while (i < r.size) {
        r[i] = a!![i]
        i++
    }
    return r
}
fun nullCell(c: Cell?): Int = if (c == null) -1 else c.v

class Cell(@JvmField var v: Int) {
    fun orZero(): Int = if (v < 0) 0 else v

    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed - 2)
    }
}
