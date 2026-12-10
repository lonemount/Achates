// achates-fixture
// source: tricky-source
// feature: KtDataComponents
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:data-components
// method: destruct(Ltricky/Pt;)I
// method: firstOnly(Ltricky/Pt;)I
// method: secondOnly(Ltricky/Pt;)I
// method: swapPair(Ltricky/Pt;)Ltricky/Pt;
// method: nested(Ltricky/Seg;)I
// method: asValues(Ltricky/Seg;)I
// method: triple(Ltricky/Tri;)J
// method: cellParts(Ltricky/Cell;)J
// method: cellWriteAfter(Ltricky/Cell;)I
// method: explicit(Ltricky/Pt;)I
// method: fromCall(I)I
// method: letDestruct(Ltricky/Pt;)I
// method: inLoop(Ltricky/Pt;I)I
// bound: n in -3..64

package tricky

// Destructuring a data class: `val (x, y) = p` calls `p.component1()` and `p.component2()` in order (an underscore skips the call). They are
// ordinary instance methods that read a field (docs/ownership.md 3, "Data classes (M6, KD1)": no exemption for a generated method), and the
// values are the fields as they are when each call runs, so `cellWriteAfter` reads both before it writes them. The components of a
// scalar class are scalars; the components of `Seg` are `Pt`, a value class, read as a copy of the field (`nested`, `asValues`). Every
// method here is ACCEPT, with the receiver built by the class's `gen` hook, and the model must agree on every component, on the
// writes of `cellWriteAfter`, and on the loop that destructures the same parameter repeatedly (`inLoop`).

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

data class Tri(val a: Int, val b: Long, val c: Boolean) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Tri = Tri(seed, seed.toLong() shl 33, seed > 1)
    }
}

data class Cell(var v: Int, var w: Long) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed, seed.toLong() * 5)
    }
}

fun destruct(p: Pt): Int {
    val (x, y) = p
    return x * 10 + y
}

fun firstOnly(p: Pt): Int {
    val (x, _) = p
    return x
}

fun secondOnly(p: Pt): Int {
    val (_, y) = p
    return y
}

fun swapPair(p: Pt): Pt {
    val (x, y) = p
    return Pt(y, x)
}

fun nested(s: Seg): Int {
    val (a, b) = s
    val (x1, y1) = a
    val (x2, y2) = b
    return (x2 - x1) * (y2 - y1)
}

fun asValues(s: Seg): Int {
    val (a, b) = s
    return a.x + b.y
}

fun triple(t: Tri): Long {
    val (a, b, c) = t
    return if (c) a + b else a - b
}

fun cellParts(c: Cell): Long {
    val (v, w) = c
    return v + w
}

fun cellWriteAfter(c: Cell): Int {
    val (v, w) = c
    c.v = v + 1
    c.w = w * 2
    return c.v
}

fun explicit(p: Pt): Int = p.component1() + p.component2()

fun fromCall(x: Int): Int {
    val (a, b) = Pt(x, x * 2)
    return a + b
}

fun letDestruct(p: Pt): Int = p.let { (x, y) -> x - y }

fun inLoop(p: Pt, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        val (x, y) = p
        s += x * i + y
        i++
    }
    return s
}
