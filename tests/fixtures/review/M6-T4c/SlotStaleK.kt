// achates-fixture
// source: promoted:review-M6-T4c
// feature: SlotStaleK
// compilers: kotlinc
// milestone: M6
// method: stale(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -8..8
// method: staleCast(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
package review

// Reviewer fixture (M6-T4c, round 1, F1): SlotStale.java under kotlinc. The slot first holds the node (the if-expression's joined
// value), then one arm stores a variant into it; on the JVM stale(6) is 0 and staleCast(6) throws ClassCastException. By
// docs/ir-spec.md 6.1 (L30, and KS3.3: an assignment kills the fact, the meet intersects) `stale` is accepted with a model that gives 0
// at k = 6, and the cast in `staleCast` is not proved: UNSUPPORTED_INSN:checkcast (7.3).

sealed class SskN

class SskV1(val a: Int) : SskN()

class SskV2(val b: Int) : SskN()

fun stale(k: Int): Int {
    var x: SskN = if (k > 0) SskV1(k) else SskV2(k)
    if (k > 5) x = SskV2(k)
    return if (x is SskV1) 1 else 0
}

fun staleCast(k: Int): Int {
    var x: SskN = if (k > 0) SskV1(k) else SskV2(k)
    if (x !is SskV1) return 0
    if (k > 5) x = SskV2(k)
    val v = x as SskV1
    return 1
}
