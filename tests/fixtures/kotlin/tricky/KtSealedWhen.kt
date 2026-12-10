// achates-fixture
// source: tricky-source
// feature: KtSealedWhen
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-when, rule:type-classes
// method: single
// method: singleStatement
// method: areaWhen
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when
// method: isEmptyArm
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when
// method: noSubject
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when
// method: statement
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when
// method: nestedWhen
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-when
// method: twoArms
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Empty;, UNKNOWN_EXTERNAL
// evidence: none
// covers: tricky:sealed-when, rule:type-classes

package tricky

// `when` over a sealed class with no `else`, exhaustive. kotlinc 2.4.20 compiles it two ways, by the number of `is` arms (docs/ir-spec.md 6.1, last
// paragraph; 7.3, "Any `invokedynamic`, including `SwitchBootstraps.typeSwitch`"):
//  - two or more `is` arms over a sealed class are one `invokedynamic typeSwitch` with a `tableswitch` on its result and a default arm that throws
//    `NoWhenBranchMatchedException`: `INVOKEDYNAMIC`, step 1, evidence `none`. That holds with a subject (`areaWhen`, `isEmptyArm`, and `statement`, the same
//    `when` used as a statement), with a nested `when` (`nestedWhen`), and with no subject but an `is` test in every condition (`noSubject`).
//    The `object` case written `is Empty` is a variant like another (3.2.4); only the form of the match decides, not the hierarchy.
//    `docs/ir-spec.md` says that the typeSwitch form would need its own design and approval.
//  - `twoArms` writes the `object` case as the value `Empty` (an equality arm): kotlinc then uses `instanceof` for the two `is` arms and
//    `Intrinsics.areEqual(s, Empty.INSTANCE)` for the object, and "reading its static `INSTANCE` and comparing it by equality remain the static and
//    call rules' refusals" (3.2.4): `UNSUPPORTED_TYPE:Ltricky/Empty;` for the `getstatic` (L38.2, a field of an object type) and
//    `UNKNOWN_EXTERNAL` for the call of `areEqual`.
//  - one `is` arm, exhaustive because the sealed class has one variant (`single`, `singleStatement`; `Box` and `Full`): `instanceof`, the narrowing,
//    and the default arm `new NoWhenBranchMatchedException; athrow`, which is a modeled exception (2.6.1, KS4: the first of the five library
//    classes, "the fresh exception in an exhaustive inline `when`'s default arm"; `()V` is an L35 descriptor). Both are ACCEPT and the model
//    keeps the default arm as a `throw`, exact even though no execution reaches it.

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

sealed class Box

class Full(@JvmField val v: Int) : Box() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Full = Full(seed)
    }
}

fun areaWhen(s: Shape): Int = when (s) {
    is Circle -> s.r * s.r * 3
    is Rect -> s.w * s.h
    is Empty -> 0
}

fun isEmptyArm(s: Shape): Int = when (s) {
    is Empty -> 1
    is Circle -> 2
    is Rect -> 3
}

fun twoArms(s: Shape): Int = when (s) {
    is Circle -> s.r
    is Rect -> s.w
    Empty -> 0
}

fun noSubject(s: Shape): Int = when {
    s is Circle -> s.r
    s is Rect -> s.w
    s is Empty -> 0
    else -> -1
}

fun statement(s: Shape, a: IntArray) {
    when (s) {
        is Circle -> a[0] = s.r
        is Rect -> a[0] = s.w
        is Empty -> a[0] = 0
    }
}

fun single(b: Box): Int = when (b) {
    is Full -> b.v
}

fun singleStatement(b: Box, a: IntArray) {
    when (b) {
        is Full -> a[0] = b.v
    }
}

fun nestedWhen(s: Shape, t: Shape): Int = when (s) {
    is Circle -> when (t) {
        is Circle -> 1
        is Rect -> 2
        is Empty -> 3
    }
    is Rect -> 4
    is Empty -> 5
}
