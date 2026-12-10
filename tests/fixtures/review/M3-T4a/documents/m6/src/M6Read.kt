package review3t4a6r

// M6-T1c reviewer step, review/M3-T4a check 10 (no fixture marker: a helper program, lifted into documents/M6Read.ir.json). E2's boundary
// uses of an M(p) binding (docs/ownership.md 5.0 and 9; docs/naming.md, "A maybe-null path at a boundary (M6, E2)"): an argument, a
// returned reference, a copy into a value-class field and a move of a fresh array into a nullable field, each with no path step and
// with field steps; two maybe lines in one call; a program local named `maybe1`; a maybe-null result returned after a loop (E3).
class Box(@JvmField var v: IntArray?) {
    constructor() : this(null)
}

class Holder(@JvmField var b: Box) {
    constructor() : this(Box())
}

class VPt(@JvmField val x: Int)

class PHold {
    @JvmField var p: VPt? = null
}

fun lenOf(a: IntArray?): Int = a?.size ?: -1

fun both(x: IntArray?, y: IntArray?): Int = lenOf(x) * 100 + lenOf(y)

fun passArg(a: IntArray?): Int = lenOf(a)

fun passField(b: Box): Int = lenOf(b.v)

fun passDeep(h: Holder): Int = lenOf(h.b.v)

fun passTwo(b: Box, c: Box): Int = both(b.v, c.v)

fun clash(a: IntArray?): Int {
    val maybe1 = 3
    return lenOf(a) + maybe1
}

fun moveIn(b: Box, n: Int) {
    b.v = if (n > 0) IntArray(n) else null
}

fun maybeArr(n: Int): IntArray? {
    var r: IntArray? = null
    if (n > 0) r = IntArray(n)
    return r
}

fun relay(n: Int): IntArray? = maybeArr(n)

fun lastOf(n: Int): IntArray? {
    var r: IntArray? = null
    var i = 0
    while (i < n) {
        r = IntArray(i + 1)
        i++
    }
    return r
}

fun copyIn(h: PHold, src: PHold) {
    h.p = src.p
}

fun copyArg(h: PHold, q: VPt?) {
    h.p = q
}
