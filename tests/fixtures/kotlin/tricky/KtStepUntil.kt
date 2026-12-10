// achates-fixture
// source: tricky-source
// feature: KtStepUntil
// compilers: kotlinc
// milestone: M4
// method: untilStepSum
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:range-step, tricky:range-until
// method: untilStepLong
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:range-step, tricky:range-until
// method: untilStepHigh
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:range-step, tricky:range-until
// method: untilStepFrom
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:range-step, tricky:range-until
// method: manualUntil
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-step, tricky:range-until
// bound: n in -5..3000
// method: manualHigh
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-step, tricky:range-until
// method: manualFrom
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-step, tricky:range-until
// bound: lo in -1000..1000, hi in -1000..1000

package tricky

// `for (i in a until b step k)` has a different form from `a..b step k` (`KtStep`): kotlinc 2.4.20 does not compute the last element
// with `ProgressionUtilKt.getProgressionLastElement`. It builds the range, `RangesKt.until(a, b)` (an `IntRange`, or a `LongRange`),
// casts it to `IntProgression` (`LongProgression`), calls `RangesKt.step(progression, k)` and keeps the result in a local, from which
// it reads `getFirst()`, `getLast()` and `getStep()` before the counted loop. Every one of these five callees is in the Kotlin
// standard library, which is a platform: a callee that a platform class declares has no model (docs/ir-spec.md 7.1: "A callee that
// a platform class declares has no record ... `UNKNOWN_EXTERNAL:<callee id>` until M5's library models"), so each caller has
// `UNKNOWN_EXTERNAL` for them. And the value that the calls make is an object of a platform class: the analysis types it "another
// reference" (L22), so the `aload` that reads it for each getter is refused (`UNSUPPORTED_INSN:aload`, a type row), and so is the
// `checkcast` of the `IntRange` to its supertype, which the lifter cannot show unable to throw for a class that is not an object
// class (L36: `UNSUPPORTED_INSN:checkcast`). Those three codes are the whole reason set of each method; the function's own
// arithmetic is a counted loop. Nothing here is a decision about `step`: it is where the standard library's code stands.
//
// What is accepted is the same loop written by hand, which no callee and no object come into. `manualUntil` visits 0, 2, 4, … below
// `n`; `manualHigh` starts ten below `MAX_VALUE`, where a loop that adds the stride and then tests the end would wrap
// (`i += 4` at `MAX_VALUE - 1` gives `MIN_VALUE`, which is below `n`, and the loop would not end), so it stops by testing the
// distance to the end before it adds, as kotlinc's own loop stops at the last element; `manualFrom` starts from a parameter. Each
// gives, on every input checked, the result of the `step` form and the same exception (the JVM, on every edge value; none throws
// here). `untilStepHigh` is the `step` form of `manualHigh` and has the reasons of its siblings.
fun untilStepSum(n: Int): Int {
    var s = 0
    for (i in 0 until n step 2) s = s * 5 + i
    return s
}

fun untilStepLong(n: Long): Long {
    var s = 0L
    for (i in 0L until n step 7L) s = s * 5L + i
    return s
}

fun untilStepHigh(n: Int): Int {
    var c = 0
    for (i in Int.MAX_VALUE - 9 until n step 4) c = c * 31 + i
    return c
}

fun untilStepFrom(lo: Int, hi: Int): Int {
    var s = 0
    for (i in lo until hi step 3) s = s * 7 + i
    return s
}

fun manualUntil(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s = s * 5 + i
        if (n - i <= 2) break
        i += 2
    }
    return s
}

fun manualHigh(n: Int): Int {
    var c = 0
    var i = Int.MAX_VALUE - 9
    while (i < n) {
        c = c * 31 + i
        if (n - i <= 4) break
        i += 4
    }
    return c
}

fun manualFrom(lo: Int, hi: Int): Int {
    var s = 0
    var i = lo
    while (i < hi) {
        s = s * 7 + i
        if (hi - i <= 3) break
        i += 3
    }
    return s
}
