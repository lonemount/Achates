// Reviewer probe of review/M6-T1e, round 1 (no fixture marker): more of 5.0 with its flags (tools/flags.txt): event 3 for a nullable
// call result in a loop, a nullable field of a value-class type, a constructor that stores a maybe-null fresh array, two nullable fields
// of one object, a copy of a conditionally moved local, the null arm's refinement of a held slot, and tests of stale bindings.
package review

class Pt(@JvmField val x: Int, @JvmField val y: Int)

class Q(@JvmField val p: Pt?, @JvmField val k: Int)

class Bag(k: Int) {
    @JvmField var v: IntArray? = if (k > 0) IntArray(k) else null
    @JvmField var w: IntArray = IntArray(1)
}

class Cell2 {
    @JvmField var v: IntArray? = null
    @JvmField var u: IntArray? = null
}

fun mk(k: Int): IntArray? = if (k > 0) IntArray(k) else null

fun prevAfterCall(n: Int): Int {
    var s = 0
    var prev: IntArray? = null
    for (i in 0 until n) {
        val r = mk(i)
        if (prev != null) s += prev.size
        prev = r
    }
    return s
}

fun prevBeforeCall(n: Int): Int {
    var s = 0
    var prev: IntArray? = null
    for (i in 0 until n) {
        if (prev != null) s += prev.size
        prev = mk(i)
    }
    return s
}

fun makeQ(k: Int): Int {
    val pt: Pt? = if (k > 0) Pt(k, k + 1) else null
    val q = Q(pt, k)
    val p2 = q.p
    return if (p2 == null) -1 else p2.x + p2.y + q.k
}

fun bagSize(k: Int): Int {
    val b = Bag(k)
    val v = b.v
    return (if (v == null) 0 else v.size) + b.w.size
}

fun twoFields(c: Cell2, k: Int): Int {
    val t: IntArray? = if (k > 0) IntArray(3) else null
    c.v = t
    val a = c.u
    if (a != null) a[0] = 8
    val b = c.v
    return (if (b == null) -1 else b.size) + (if (a == null) 0 else a[0])
}

fun aliasMaybe(c: Cell2, k: Int): Int {
    val t: IntArray? = if (k > 0) IntArray(2) else null
    val u = t
    c.v = t
    if (u != null) {
        u[1] = 6
    }
    val r = c.v
    return if (r == null) -1 else r[1]
}

fun clearThenTest(c: Cell2): Int {
    val x = c.v
    if (x == null) {
        val y = c.v
        return if (y == null) -2 else y.size
    }
    return x.size
}

fun swapFields(c: Cell2): Int {
    val a = c.v
    val b = c.u
    c.v = null
    c.u = null
    return (if (a == null) 0 else 1) + (if (b == null) 0 else 2)
}
