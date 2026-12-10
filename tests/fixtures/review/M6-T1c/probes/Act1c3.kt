// M6-T1c reviewer, round 3 (run.sh check 7; no fixture marker: a helper program). docs/naming.md's three M6 entries ("A maybe-null
// path at a boundary (M6, E2)", "A maybe-null argument's write-back (M6, E2)", "Allocation-root placeholders (M6, E3)") on shapes
// that review/M3-T4a's documents/m6 do not hold: the call's result assigned to its own M(p) argument, a constructor's placeholder and
// its own nullable parameter written back, two kept roots (one made only in a loop), two conditional write-backs into one root, a
// copy and a move whose base has a field step, a maybe-null result beside a written parameter. And the staleness that E2's present
// arm relies on (docs/ownership.md 4, C3: an M(p) local is null or the object at p): a snapshot whose slot is replaced, cleared,
// replaced by a callee or in a loop, and the previous iteration's object (event 3), each AMBIGUOUS_PATH; the same object written
// through the slot is not stale.
package review1c3

class Box(@JvmField var v: IntArray?) {
    constructor() : this(null)
}

class VPt(@JvmField val x: Int)

class Cell {
    @JvmField var p: VPt? = null
    @JvmField var n: Int = 0
}

fun fill(a: IntArray?) {
    if (a != null && a.size > 0) a[0] = a[0] + 7
}

fun fillNew(a: IntArray?): IntArray? {
    if (a != null && a.size > 0) a[0] = 9
    return IntArray(2)
}

fun lenOf(a: IntArray?): Int = a?.size ?: -1

// E2: the call's result goes to the argument's own local; the write-back tests the snapshot of the call.
fun reassign(b: Box): Int {
    var x = b.v
    x = fillNew(x)
    return lenOf(x) * 100 + (b.v?.get(0) ?: -1)
}

// E2 + E3: a fresh root, maybe-null, written back by a callee and then returned.
fun localWb(n: Int): IntArray? {
    var t: IntArray? = null
    if (n > 0) t = IntArray(n)
    fill(t)
    return t
}

// E3 with two roots: A(0) always made, A(1) made only in the loop.
fun twoRoots(n: Int): Int {
    val keep = IntArray(2)
    var last: IntArray? = null
    var i = 0
    while (i < n) {
        val c = IntArray(i + 1)
        c[0] = i
        last = c
        i++
    }
    keep[0] = 5
    return keep[0] + (last?.size ?: -1) * 10 + (last?.get(0) ?: -1) * 100
}

// E3 in a constructor: M(A(0)) stored into a nullable field (move, or null store).
class HoldC(n: Int) {
    @JvmField var a: IntArray? = null
    init {
        var t: IntArray? = null
        if (n > 0) t = IntArray(n)
        a = t
    }
}

fun holdLen(n: Int): Int = HoldC(n).a?.size ?: -1

// E2 in a constructor: its own nullable parameter written by a callee.
class Wrap(a: IntArray?) {
    @JvmField var n: Int = 0
    init {
        fill(a)
        n = lenOf(a)
    }
}

fun wrapN(a: IntArray?): Int = Wrap(a).n

// E2: a value-class result, maybe-null, returned.
fun vMaybe(n: Int): VPt? {
    var p: VPt? = null
    if (n > 0) p = VPt(n)
    return p
}

// E2: a value-class maybe copied into a nullable field, then the same local passed on.
fun vStore(c: Cell, n: Int): Int {
    var p: VPt? = null
    if (n > 0) p = VPt(n)
    c.p = p
    c.n = vX(p)
    return c.n
}

fun vX(p: VPt?): Int = p?.x ?: -5

// E2: one M(p) passed twice to a callee that writes neither.
fun both(x: IntArray?, y: IntArray?): Int = lenOf(x) * 100 + lenOf(y)

fun twice(b: Box): Int = both(b.v, b.v)

// E2: the write-back of an M(A(0)) argument inside a loop, then the maybe returned.
fun loopWb(n: Int): IntArray? {
    var t: IntArray? = null
    if (n > 1) t = IntArray(n)
    var i = 0
    while (i < n) {
        fill(t)
        i++
    }
    return t
}

class Outer(@JvmField var c: Cell, @JvmField var x: Box) {
    constructor() : this(Cell(), Box())
}

class Pair2(@JvmField var a: IntArray?, @JvmField var b: IntArray?) {
    constructor() : this(null, null)
}

// E2: a copy into a value-class field whose base has a field step: the base's path first, then the maybe line.
fun deepCopy(o: Outer, n: Int) {
    var p: VPt? = null
    if (n > 0) p = VPt(n)
    o.c.p = p
}

// E2: a move of M(A(0)) into a nullable field whose base has a field step, then the moved local passed on.
fun deepMove(o: Outer, n: Int): Int {
    var t: IntArray? = null
    if (n > 0) t = IntArray(n)
    o.x.v = t
    fill(t)
    return lenOf(o.x.v)
}

fun fillBoth(x: IntArray?, y: IntArray?) {
    fill(x)
    fill(y)
}

// E2: two conditional write-backs into one root by two field steps; the second reads the root the first made.
fun passPair(p: Pair2): Int {
    fillBoth(p.a, p.b)
    return (p.a?.get(0) ?: -1) * 100 + (p.b?.get(0) ?: -1)
}

// E2 + E3: a maybe-null fresh result returned by a method that also hands back a written parameter.
fun retW(b: Box, n: Int): IntArray? {
    b.v = IntArray(1)
    var t: IntArray? = null
    if (n > 0) t = IntArray(n)
    return t
}

fun replace(b: Box) {
    b.v = IntArray(5)
}

fun clear(b: Box) {
    b.v = null
}

// stale: a callee replaces the slot: the old snapshot no longer names the object at b.v
fun staleCallee(b: Box): Int {
    val x = b.v
    replace(b)
    return lenOf(x)
}

// stale: a direct store replaces the slot
fun staleStore(b: Box): Int {
    val x = b.v
    b.v = IntArray(7)
    return lenOf(x)
}

// stale: the slot cleared
fun staleClear(b: Box): Int {
    val x = b.v
    b.v = null
    return lenOf(x)
}

// stale: the slot cleared by a callee, then the snapshot tested
fun staleClearCallee(b: Box): Int {
    val x = b.v
    clear(b)
    return if (x != null) x.size else -9
}

// stale: the slot replaced in a loop
fun staleLoop(b: Box, n: Int): Int {
    val x = b.v
    var i = 0
    while (i < n) {
        b.v = IntArray(i + 1)
        i++
    }
    return lenOf(x)
}

// not stale: contents written through the slot: the same object, so the snapshot sees it (not stale)
fun sameObj(b: Box): Int {
    val x = b.v
    fill(b.v)
    return if (x != null && x.size > 0) x[0] else -3
}

// stale: event 3: the previous iteration's object held across a new run of its site
fun prevIter(n: Int): Int {
    var x: IntArray? = null
    var prev: IntArray? = null
    var i = 0
    while (i < n) {
        prev = x
        val c = IntArray(1)
        c[0] = i
        x = c
        i++
    }
    return if (prev != null) prev[0] else -1
}

// stale: event 3 with the maybe passed at a boundary
fun prevIterPass(n: Int): Int {
    var x: IntArray? = null
    var prev: IntArray? = null
    var i = 0
    while (i < n) {
        prev = x
        x = IntArray(i + 1)
        i++
    }
    return lenOf(prev)
}

// not stale: the snapshot replaced by the write-back's own argument: x passed, then the slot re-read
fun wbThenSlot(b: Box): Int {
    val x = b.v
    fill(x)
    return lenOf(b.v) * 10 + (if (x != null && x.size > 0) x[0] else -1)
}
