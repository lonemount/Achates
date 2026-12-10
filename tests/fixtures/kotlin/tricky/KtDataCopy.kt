// achates-fixture
// source: tricky-source
// feature: KtDataCopy
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:data-copy, rule:callee-models
// method: moveRight(Ltricky/Pt;I)Ltricky/Pt;
// method: withY(Ltricky/Pt;I)Ltricky/Pt;
// method: copyBoth(Ltricky/Pt;II)Ltricky/Pt;
// method: copyNone(Ltricky/Pt;)Ltricky/Pt;
// method: chain(Ltricky/Pt;)Ltricky/Pt;
// method: swapAxes(Ltricky/Pt;)Ltricky/Pt;
// method: loopCopy(Ltricky/Pt;I)Ltricky/Pt;
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:data-copy, rule:merge-paths
// method: loopCopyX(Ltricky/Pt;I)Ltricky/Pt;
// bound: n in -3..64
// method: replaceBoth(Ltricky/Seg;Ltricky/Pt;Ltricky/Pt;)Ltricky/Seg;
// method: replaceB(Ltricky/Seg;Ltricky/Pt;)Ltricky/Seg;
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: tricky:data-copy, rule:null-elements
// method: replaceA(Ltricky/Seg;Ltricky/Pt;)Ltricky/Seg;
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: tricky:data-copy, rule:null-elements
// method: replaceNone(Ltricky/Seg;)Ltricky/Seg;
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: tricky:data-copy, rule:null-elements
// method: nestedCopy(Ltricky/Seg;I)Ltricky/Seg;
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: tricky:data-copy, rule:null-elements
// method: cellV(Ltricky/Cell;)Ltricky/Cell;
// method: cellBump(Ltricky/Cell;)I
// method: wideN(Ltricky/Wide;)Ltricky/Wide;
// method: wideFlag(Ltricky/Wide;)Ltricky/Wide;

package tricky

// `p.copy(x = ...)` with one argument changed. kotlinc calls the marker method `copy$default(p, <values>, mask, null)`: the arguments that the
// caller did not give are `0`/`0L`/`false`/`0` for a scalar and `aconst_null` for a reference, and the mask has a bit for each of them
// (docs/ir-spec.md L40: the instruction before the invocation is `aconst_null`, so the call links and omits the marker). A caller that
// gives every argument calls `copy(...)` itself (`copyBoth`, `swapAxes`, `replaceBoth`). On `Pt`, `Cell` and `Wide`, whose parameters are
// scalars, the marker method has no reference local to reassign and its model is callable (docs/ownership.md 5.1): every caller is
// ACCEPT, and the model must give the copy with the changed field and the others from the original, a fresh object each time (`chain`,
// `loopCopy`, `cellBump` writes the original after copying it).
//
// `Seg` has two reference parameters. `Seg.copy$default` reassigns each of them from a field of `this` on the arm where the mask bit is
// set (two paths at the join, `AMBIGUOUS_PATH`: the same reason as in KtDataClass), so it is outside S. A caller that leaves a reference
// out passes `aconst_null` for it to a parameter with no `nullable` flag: `NULL_ELEMENTS` (call-sites; section 5.1). That is `replaceA`,
// `replaceB`, `replaceNone` and `nestedCopy`, REJECT with that code alone and evidence `none`: "an ordinary method outside S has exactly
// its own reasons: the closure adds none to it" (section 8, "Callees"), so no `UNKNOWN_EXTERNAL` for the callee outside S*. The caller
// that gives both (`replaceBoth`) calls `copy` and is ACCEPT. Each class has a `gen` hook.
//
// `loopCopy` copies in a loop (`q = q.copy(x = q.x + 1)`): at the loop head `q` is the parameter's path on entry and the fresh root of
// the previous `copy` afterwards, two paths, and its use is `AMBIGUOUS_PATH` (section 4, "Join"; a call result is `A(s)`). `loopCopyX` keeps the
// running value in an `Int` and copies once: ACCEPT.

data class Pt(val x: Int, val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed, -seed * 3)
    }
}

data class Seg(val a: Pt, val b: Pt) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(Pt(seed, 1), Pt(seed + 2, 3))
    }
}

data class Cell(var v: Int, var w: Long) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed, seed.toLong() * 5)
    }
}

data class Wide(val n: Int, val f: Long, val ok: Boolean, val b: Byte, val s: Short, val c: Char) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Wide = Wide(seed, seed.toLong() shl 33, seed > 1, seed.toByte(), seed.toShort(), 'q')
    }
}

fun moveRight(p: Pt, d: Int): Pt = p.copy(x = p.x + d)

fun withY(p: Pt, y: Int): Pt = p.copy(y = y)

fun copyBoth(p: Pt, x: Int, y: Int): Pt = p.copy(x, y)

fun copyNone(p: Pt): Pt = p.copy()

fun chain(p: Pt): Pt = p.copy(x = 1).copy(y = 2)

fun swapAxes(p: Pt): Pt = p.copy(x = p.y, y = p.x)

fun loopCopy(p: Pt, n: Int): Pt {
    var q = p
    var i = 0
    while (i < n) {
        q = q.copy(x = q.x + 1)
        i++
    }
    return q
}

fun loopCopyX(p: Pt, n: Int): Pt {
    var x = p.x
    var i = 0
    while (i < n) {
        x += 1
        i++
    }
    return p.copy(x = x)
}

fun replaceBoth(s: Seg, a: Pt, b: Pt): Seg = s.copy(a, b)

fun replaceB(s: Seg, b: Pt): Seg = s.copy(b = b)

fun replaceA(s: Seg, a: Pt): Seg = s.copy(a = a)

fun replaceNone(s: Seg): Seg = s.copy()

fun nestedCopy(s: Seg, x: Int): Seg = s.copy(b = s.b.copy(x = x))

fun cellV(c: Cell): Cell = c.copy(v = 3)

fun cellBump(c: Cell): Int {
    val d = c.copy(w = c.w + 1)
    c.v = c.v + 1
    return d.v - c.v
}

fun wideN(w: Wide): Wide = w.copy(n = 5)

fun wideFlag(w: Wide): Wide = w.copy(ok = !w.ok, b = 1, s = 2, c = 'z')
