// achates-fixture
// source: tricky-source
// feature: KtUnsignedRangeOutside
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// evidence: none
// covers: tricky:unsigned-range, rule:callee-models
// method: inDown-*(III)Z
// reason: UNSUPPORTED_INSN:checkcast, UNKNOWN_EXTERNAL
// method: notInDown-*(III)Z
// reason: UNSUPPORTED_INSN:checkcast, UNKNOWN_EXTERNAL
// method: inDownL-*(JJJ)Z
// reason: UNSUPPORTED_INSN:checkcast, UNKNOWN_EXTERNAL
// method: whenDown-*(I)I
// reason: UNSUPPORTED_INSN:checkcast, UNKNOWN_EXTERNAL
// method: inRev-*(III)Z
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: inRevUntil-*(III)Z
// reason: UNSUPPORTED_INSN:checkcast, UNKNOWN_EXTERNAL
// method: forRevUntil-*(II)I
// reason: UNSUPPORTED_INSN:checkcast, UNSUPPORTED_INSN:aload, UNKNOWN_EXTERNAL
// method: forRevLt-*(II)I
// reason: UNSUPPORTED_INSN:checkcast, UNSUPPORTED_INSN:aload, UNKNOWN_EXTERNAL
// method: stored-*(III)Z
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: forStored-*(II)I
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: passed-*(ILkotlin/ranges/UIntRange;)Z
// reason: UNSUPPORTED_TYPE:Lkotlin/ranges/UIntRange;, UNKNOWN_EXTERNAL
// method: returned-*(II)Lkotlin/ranges/UIntRange;
// reason: UNSUPPORTED_TYPE:Lkotlin/ranges/UIntRange;, UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: containsBy-*(III)Z
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: forStep-*(II)I
// reason: UNKNOWN_EXTERNAL
// method: forDownStep-*(II)I
// reason: UNKNOWN_EXTERNAL
// method: firstOf-*(II)I
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: lastOf-*(II)I
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: emptyOf-*(II)Z
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: countOf-*(II)I
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL

package tricky

// The unsigned range forms that docs/ir-spec.md 7.2 (KU1, decision "M6-T2a-r2") names *outside* the grammar of in-place ranges: `x in a downTo b`
// (and its `!in` and `when`-arm forms), a test of any reversed range, a `for` over a reversed `until` or `..<`, a range stored in a local,
// passed or returned, `r.contains(x)` by name, `step`, and `first`, `last`, `isEmpty`, `count`. "They construct a range/progression or box a value and name
// `URangesKt.downTo-...`, `until-...`, `reversed`, `step`, `UIntRange.<init>`, progression getters, `UProgressionUtilKt.getProgressionLastElement-...`,
// `UInt.box-impl` or `CollectionsKt.contains/count`: none is a row ... Their calls stay unknown unless a separate existing rule already models an
// exact target; other instruction/type refusals still apply." Every method here is REJECT, evidence `none`, and always with
// `UNKNOWN_EXTERNAL` (7.1: a platform callee without a row has no model for the call; the details are written bare). Beside it:
//  - `UNSUPPORTED_INSN:new` (step 1): the form builds a `kotlin.ranges.UIntRange`, a platform class that is not an exception (L31): `inRev`, `stored`,
//    `forStored`, `returned`, `containsBy`, `firstOf`, `lastOf`, `emptyOf`, `countOf`.
//  - `UNSUPPORTED_TYPE:Lkotlin/ranges/UIntRange;` (step 1): `passed` takes and `returned` returns the range.
//  - the type rows of step 3, which run only when steps 1 and 2 found nothing: a `checkcast` of the opaque result of a platform call
//    (to `Iterable` for `contains`, to `UIntProgression` for `reversed`; L36: the analysis shows neither cannot throw) in `inDown`,
//    `notInDown`, `inDownL`, `whenDown` and `inRevUntil`; and in `forRevUntil` and `forRevLt` also the `aload` of the slot that holds the
//    progression, another reference (L22).
// `forStep` and `forDownStep` use only ints and the call of `getProgressionLastElement`, with the comparisons of the K rows: `UNKNOWN_EXTERNAL`
// alone. The in-place forms of the same positions are `KtUnsignedInRange` and `KtUnsignedForRange`.

fun inDown(x: UInt, a: UInt, b: UInt): Boolean = x in a downTo b

fun notInDown(x: UInt, a: UInt, b: UInt): Boolean = x !in a downTo b

fun inDownL(x: ULong, a: ULong, b: ULong): Boolean = x in a downTo b

fun whenDown(x: UInt): Int = when (x) {
    in 10u downTo 5u -> 1
    else -> 2
}

fun inRev(x: UInt, a: UInt, b: UInt): Boolean = x in (a..b).reversed()

fun inRevUntil(x: UInt, a: UInt, b: UInt): Boolean = x in (a until b).reversed()

fun forRevUntil(a: UInt, b: UInt): Int {
    var s = 0
    for (i in (a until b).reversed()) s += 1
    return s
}

fun forRevLt(a: UInt, b: UInt): Int {
    var s = 0
    for (i in (a..<b).reversed()) s += 1
    return s
}

fun stored(x: UInt, a: UInt, b: UInt): Boolean {
    val r = a..b
    return x in r
}

fun forStored(a: UInt, b: UInt): Int {
    val r = a..b
    var s = 0
    for (i in r) s += 1
    return s
}

fun passed(x: UInt, r: UIntRange): Boolean = x in r

fun returned(a: UInt, b: UInt): UIntRange = a..b

fun containsBy(x: UInt, a: UInt, b: UInt): Boolean = (a..b).contains(x)

fun forStep(a: UInt, b: UInt): Int {
    var s = 0
    for (i in a..b step 2) s += 1
    return s
}

fun forDownStep(a: UInt, b: UInt): Int {
    var s = 0
    for (i in a downTo b step 3) s += 1
    return s
}

fun firstOf(a: UInt, b: UInt): UInt = (a..b).first

fun lastOf(a: UInt, b: UInt): UInt = (a..b).last

fun emptyOf(a: UInt, b: UInt): Boolean = (a..b).isEmpty()

fun countOf(a: UInt, b: UInt): Int = (a..b).count()
