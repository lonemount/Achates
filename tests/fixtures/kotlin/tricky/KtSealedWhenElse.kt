// achates-fixture
// source: tricky-source
// feature: KtSealedWhenElse
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-when-else, rule:type-classes
// method: oneArm
// method: oneArmObject
// method: ifIs
// method: ifIsElse
// method: noSubjectOne
// method: guard
// method: guardNoSubject
// method: notIs
// method: inLoop
// bound: n in -3..64
// method: twoParams
// method: twoArms
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when-else
// method: noSubjectTwo
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when-else
// method: orArm
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when-else
// method: eqEmpty
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Empty;, UNKNOWN_EXTERNAL
// evidence: none
// covers: tricky:sealed-when-else, rule:type-classes

package tricky

// `when` over a sealed class with an `else` branch, and the `if (x is P)` forms. As in KtSealedWhen, kotlinc 2.4.20 compiles two or more `is`
// arms (`twoArms`; the one arm that lists two classes, `orArm`; the no-subject form with two `is` conditions, `noSubjectTwo`) to
// `invokedynamic typeSwitch`: `INVOKEDYNAMIC` (docs/ir-spec.md 6.1, 7.3). One `is` arm, with or without a subject, an `if` and an `if`/`else` expression, a guard
// in the arm or in a `&&` condition, `!is`, the `object` case written `is Empty`, a test in a loop and tests on two parameters are
// `instanceof` and a smart-cast `checkcast`, which the must-analysis of 6.1 proves on the edge of the test (the true edge, or the
// false edge of `!is`; the loop's back edge leaves the tested local alone, so the fact survives): the `test` and the marked narrowing of 3.2.4 and
// 3.3, with the sealed `Shape` as a node parameter (ownership 3.1): ACCEPT, with `closed_world` listed. `eqEmpty` writes the `object` as a value
// (`Empty ->` is `Intrinsics.areEqual(s, Empty.INSTANCE)`): `UNSUPPORTED_TYPE:Ltricky/Empty;` and `UNKNOWN_EXTERNAL`, as in KtSealedWhen.

sealed class Shape

class Circle(@JvmField val r: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Rect = Rect(seed, seed + 1)
    }
}

object Empty : Shape()

fun twoArms(s: Shape): Int = when (s) {
    is Circle -> s.r * 2
    is Rect -> s.w + s.h
    else -> -1
}

fun oneArm(s: Shape): Int = when (s) {
    is Circle -> s.r
    else -> -1
}

fun oneArmObject(s: Shape): Int = when (s) {
    is Empty -> 1
    else -> 0
}

fun ifIs(s: Shape): Int {
    if (s is Circle) return s.r
    return -1
}

fun ifIsElse(s: Shape): Int = if (s is Rect) s.w * s.h else 0

fun noSubjectOne(s: Shape): Int = when {
    s is Circle -> s.r
    else -> 0
}

fun noSubjectTwo(s: Shape): Int = when {
    s is Circle -> s.r
    s is Rect -> s.w
    else -> 0
}

fun guard(s: Shape): Int = when (s) {
    is Circle -> if (s.r > 3) 1 else 2
    else -> 0
}

fun guardNoSubject(s: Shape): Int = when {
    s is Circle && s.r > 3 -> 1
    else -> 0
}

fun eqEmpty(s: Shape): Int = when (s) {
    Empty -> 1
    else -> 0
}

fun notIs(s: Shape): Int = when (s) {
    !is Circle -> 0
    else -> s.r
}

fun orArm(s: Shape): Int = when (s) {
    is Circle, is Rect -> 1
    else -> 0
}

fun inLoop(s: Shape, n: Int): Int {
    var c = 0
    var i = 0
    while (i < n) {
        if (s is Circle) c += s.r
        i++
    }
    return c
}

fun twoParams(s: Shape, t: Shape): Int = when (s) {
    is Circle -> if (t is Circle) 1 else 2
    else -> 3
}
