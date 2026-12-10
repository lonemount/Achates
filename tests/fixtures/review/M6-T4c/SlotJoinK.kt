// achates-fixture
// source: promoted:review-M6-T4c
// feature: SlotJoinK
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: varThenIf(I)I
// method: loopBack(I)I
// bound: k in -3..6
// method: loopFirst(I)I
// bound: k in -3..6
package review

// Reviewer fixture (M6-T4c, round 1, F1): SlotJoin.java's shapes under kotlinc. kotlinc writes `checkcast SjkN` after each
// allocation; that cast cannot throw, so the value keeps its variant (docs/ir-spec.md L36), and each store writes the variant into a
// slot that is the node at the join (6.1, L30). By the texts these are ordinary flows into a node-typed local (docs/ownership.md 3.1)
// and tests of the tag: lifted and accepted, the model equal to the JVM. (`val x: SjkN` assigned on two arms is left out: kotlinc
// stores null into the slot first, and that null store into a slot of several class types is L22's refusal.)

sealed class SjkN

class SjkV1(val a: Int) : SjkN()

class SjkV2(val b: Int) : SjkN()

fun varThenIf(k: Int): Int {
    var x: SjkN = SjkV1(k)
    if (k > 5) x = SjkV2(k)
    return if (x is SjkV1) 1 else 0
}

fun loopBack(k: Int): Int {
    var x: SjkN = SjkV1(k)
    var s = 0
    for (i in 0 until k) {
        if (x is SjkV1) s += 1
        x = SjkV2(i)
    }
    return s
}

fun loopFirst(k: Int): Int {
    var x: SjkN = SjkV1(k)
    var s = 0
    for (i in 0 until k) {
        if (x is SjkV1) s += 1
        x = if (i >= 0) SjkV2(i) else x
    }
    return s
}
