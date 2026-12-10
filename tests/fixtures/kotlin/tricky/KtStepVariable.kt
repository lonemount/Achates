// achates-fixture
// source: tricky-source
// feature: KtStepVariable
// compilers: kotlinc
// milestone: M4
// method: variableUp
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL:kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I
// evidence: none
// covers: tricky:range-step
// method: variableDown
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL:kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I
// evidence: none
// covers: tricky:range-step, tricky:range-downto
// method: variableLong
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL:kotlin.internal.ProgressionUtilKt#getProgressionLastElement(JJJ)J
// evidence: none
// covers: tricky:range-step
// method: variableUntil
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:range-step, tricky:range-until
// method: manualUp
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-step
// bound: n in -5..3000, k in -3..60
// method: manualDown
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-step, tricky:range-downto
// bound: n in -5..3000, k in -3..60

package tricky

// A stride that is a parameter. kotlinc must check it at run time (a step of 0 or less is an error), so `0..n step k` is not the
// call alone that `KtStep` has for a constant stride: before the call of `ProgressionUtilKt.getProgressionLastElement` it writes
// `if (k <= 0) throw IllegalArgumentException("Step must be positive, was: " + k)`, with the message made by `invokedynamic`
// (`makeConcatWithConstants`). So `variableUp`, `variableDown` and `variableLong` have two reasons: `INVOKEDYNAMIC` (a refused
// instruction, docs/ir-spec.md section 7, step 1) and `UNKNOWN_EXTERNAL` for the library's function (7.1 names it, with the
// descriptor `(III)I` or `(JJJ)J`). The `new` of `IllegalArgumentException`, one of the twelve predefined classes, its constructor
// and the `athrow` are not refused (L31, L35), so there is no reason beside those two. `variableUntil` uses `until`, where the
// check is made by `RangesKt.step` itself and the function has no `invokedynamic`: its reasons are those of `KtStepUntil`.
//
// What is accepted is the same loops written by hand with the same check, which throws the same `IllegalArgumentException` (a
// text without a concatenation, since only the class is compared): `manualUp` visits 0, k, 2k, … up to `n`, and `manualDown`
// visits n, n-k, … down to 0. Each tests the distance to the end before it adds the stride, so a stride past the end does not wrap
// the counter. On the JVM, for `n` from -10 to 300 and `k` from -4 to 40, each equals the `step` form, the exception included. The
// bounds keep the number of turns at 3,000.
fun variableUp(n: Int, k: Int): Int {
    var s = 0
    for (i in 0..n step k) s = s * 3 + i
    return s
}

fun variableDown(n: Int, k: Int): Int {
    var s = 0
    for (i in n downTo 0 step k) s = s * 3 + i
    return s
}

fun variableLong(n: Long, k: Long): Long {
    var s = 0L
    for (i in 0L..n step k) s += i
    return s
}

fun variableUntil(n: Int, k: Int): Int {
    var s = 0
    for (i in 0 until n step k) s = s * 3 + i
    return s
}

fun manualUp(n: Int, k: Int): Int {
    if (k <= 0) throw IllegalArgumentException("Step must be positive")
    var s = 0
    var i = 0
    while (i <= n) {
        s = s * 3 + i
        if (n - i < k) break
        i += k
    }
    return s
}

fun manualDown(n: Int, k: Int): Int {
    if (k <= 0) throw IllegalArgumentException("Step must be positive")
    var s = 0
    var i = n
    while (i >= 0) {
        s = s * 3 + i
        if (i < k) break
        i -= k
    }
    return s
}
