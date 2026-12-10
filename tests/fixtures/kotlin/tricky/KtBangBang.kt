// achates-fixture
// source: tricky-source
// feature: KtBangBang
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:bang-bang, rule:nonnull-params
// method: bangLen
// method: bangSumLoop
// method: bangTwoParams
// method: bangStoreThenRead
// method: bangLongElem
// method: bangRowLen
// method: bangCellValue
// method: bangCellSet

package tricky

// `x!!` on a parameter whose Kotlin type is nullable (`IntArray?`, `Cell?`). kotlinc writes `dup; invokestatic
// Intrinsics.checkNotNull(Object)V` for it, which the lifter turns into the IR's `check.nonnull` (docs/ir-spec.md L29), and a
// parameter of a nullable type has no `checkNotNullParameter` at the start. The checker takes the `check.nonnull` of a parameter as a
// no-op under `nonnull(p)` (docs/ownership.md section 6, `nonnull-params`: a parameter "passed to Kotlin's `Intrinsics.checkNotNull*`"),
// so every method here is ACCEPT, and the model must behave as the JVM: the same result, the same writes.
//
// The file is about `!!` in the places a program writes it: in a loop, on two parameters, before a store, on an element type other than
// `int`, on a row, and on the parameter of a class type. Array parameters only carry the null test in the bytecode; the IR meaning is
// the one of `KtIntrinsicsCheckNotNull` (M3), here with the shapes M6's `nullable` flag will read. The header was derived from the docs
// as they are at M5: when M6-T1a's text lands, derive it again (fixture checklist, item c); a nullable parameter whose `nonnull(p)` is
// waived changes the inputs of the run (a null among them), not the verdict, if the text says so.
class Cell(@JvmField var v: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed)
    }
}

fun bangLen(a: IntArray?): Int = a!!.size

fun bangSumLoop(a: IntArray?, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n && i < a!!.size) {
        s += a[i]
        i++
    }
    return s
}

fun bangTwoParams(a: IntArray?, b: IntArray?, i: Int): Int = a!![i] + b!![i]

fun bangStoreThenRead(a: IntArray?, i: Int, v: Int): Int {
    a!![i] = v
    return a[i] + a.size
}

fun bangLongElem(a: LongArray?, i: Int): Long = a!![i]

fun bangRowLen(m: Array<IntArray>?, i: Int): Int = m!![i].size

fun bangCellValue(c: Cell?): Int = c!!.v

fun bangCellSet(c: Cell?, v: Int) {
    c!!.v = v
}
