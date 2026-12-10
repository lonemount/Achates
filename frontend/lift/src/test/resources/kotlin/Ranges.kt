package p

// Kotlin's ranges and what they call (M2-T2b). `until`, `downTo` and `..` over Int and Long are loops with no call (`Shapes.kt` in
// frontend/structure runs them). `step` is not: kotlinc 2.4.20 calls `kotlin.internal.ProgressionUtilKt.getProgressionLastElement`
// (a static method of the standard library, with a `nop` and an `athrow` in its code, so it has no model), or builds an `IntProgression`
// through `RangesKt` and calls its methods (references: no model either). A caller of such a function is refused with
// UNKNOWN_EXTERNAL, the callee's id, and nothing else (STATUS.md, "Findings", M2-F2; OtherCompilersTest, `ranges`).

fun stepClosed(n: Int): Int {
    var s = 0
    for (i in 0..n step 2) s += i
    return s
}

fun stepDown(n: Int): Int {
    var s = 0
    for (i in n downTo 0 step 3) s += i
    return s
}

fun stepLong(n: Long): Long {
    var s = 0L
    for (i in 0L..n step 7L) s += i
    return s
}

// until + step: a call of RangesKt.until and RangesKt.step, an IntProgression
fun untilStep(n: Int): Int {
    var s = 0
    for (i in 0 until n step 2) s += i
    return s
}

// the stride is a parameter: a check with a message built by invokedynamic
fun stepVariable(n: Int, k: Int): Int {
    var s = 0
    for (i in 0..n step k) s += i
    return s
}

// a plain range checked for membership: two comparisons, no call
fun inRange(x: Int): Int = if (x in 5..10) 1 else 0
fun notInRange(x: Int): Int = if (x !in -3..3) 1 else 0
fun inLongRange(x: Long): Int = if (x in 5L..10L) 1 else 0
