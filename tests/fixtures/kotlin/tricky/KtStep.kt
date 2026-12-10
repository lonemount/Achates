// achates-fixture
// source: tricky-source
// feature: KtStep
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: tricky:range-step
// method: stepToLast
// method: stepDown
// method: stepClosed
// method: stepThree
// method: stepLong

package tricky

// `step` changes the stride of a range: `0..n - 1 step 2` visits 0, 2, 4, … up to `n - 1`, and `n downTo 0 step 3` visits n,
// n-3, … down to 0. kotlinc writes these as primitive loops: before the loop it computes the last element the stride reaches
// with one static call of the standard library, `ProgressionUtilKt.getProgressionLastElement(first, last, step)` (an Int or
// Long function), then loops `i = first; while (…) { …; if (i == last) break; i += step }`, so the counter never passes
// the last element and cannot wrap. The stride is a constant: a stride that comes from a parameter makes kotlinc add a check
// that builds the message "Step must be positive, was: $k" with `invokedynamic`, so none is written here.
//
// The verdict is REJECT. The library function is on the class path of the extraction (docs/fixture-format.md section 5), but it is a method of the
// Kotlin standard library, a platform class (docs/ir-spec.md 2.6, 7.1): it has no record and no model from M4 on (in M3 the closure
// lifted it and refused it for its own code), so each caller has `UNKNOWN_EXTERNAL` for it, which is the only reason: the callers' own
// code is straight arithmetic and a counted loop. So these functions are accepted only when a later milestone models that function.
// See STATUS "Findings", M2-F2. (If they are ever accepted they need `bound: n in -5..3000` on every method: the loops count to
// `n`, which for `n` = MAX_VALUE is a billion turns.)
// `0 until n step 2` is not written here: kotlinc 2.4.20 compiles it with two calls (`RangesKt.until`, `RangesKt.step`) that
// build `IntRange` and `IntProgression` objects, which the model has no way to hold (STATUS "Findings", M2-F2).
fun stepToLast(n: Int): Int {
    var s = 0
    for (i in 0..n - 1 step 2) s += i
    return s
}
fun stepDown(n: Int): Int {
    var s = 0
    for (i in n downTo 0 step 3) s += i
    return s
}
fun stepClosed(n: Int): Int {
    var s = 0
    for (i in 0..n step 2) s = s * 5 + i
    return s
}
fun stepThree(n: Int): Int {
    var c = 0
    for (i in 1..n - 1 step 3) c += i and 3
    return c
}
fun stepLong(n: Long): Long {
    var s = 0L
    for (i in 0L..n - 1L step 7L) s += i
    return s
}
