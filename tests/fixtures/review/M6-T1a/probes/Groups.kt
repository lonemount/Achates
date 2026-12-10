package review2

// Round 2 of step 0: the shapes KN4 reasons about (copy groups, the allocation rule, the boundary of a nullable field), lifted by
// today's tool (expected/verdicts.txt) and run on the JVM (tools/Run2.java, expected/jvm2.txt). No fixture marker.

fun sum(a: IntArray): Int { var s = 0; for (x in a) s += x; return s }
class F(var v: IntArray?, val w: IntArray?) {
    // a store of null into a nullable field after the test of a local read from it
    fun nullStore(): Int { val t = v; if (t != null) { v = null; return t[0] }; return 0 }
    fun nullStoreReread(): Int { val t = v; if (t != null) { v = null; val u = v; return u?.size ?: -5 }; return 0 }
    fun clearV() { v = null }
    fun clearThenUse(): Int { val t = v; if (t != null) { clearV(); return t[0] }; return 0 }
    fun clearThenReread(): Int { val t = v; if (t != null) { clearV(); val u = v; return u?.size ?: -5 }; return 0 }
    // a store of a maybe-null (conditional move), then the use of the stored local
    fun condMove(n: Int): Int { val t = if (n > 0) IntArray(n) else null; v = t; return t?.size ?: -1 }
    fun condMoveThenRead(n: Int): Int { val t = if (n > 0) IntArray(n) else null; v = t; val u = v; return u?.size ?: -1 }
    // round 3, the write rule (a'): a store of null in one arm only, then a re-read after the join (t stale at the join, u a new group)
    fun nullStoreJoin(c: Boolean): Int { val t = v; if (t == null) return 0; if (c) { v = null }; val u = v; return u?.size ?: -5 }
    // a scalar store through the tested local covers no path of the slot: the group keeps holding it, the re-read joins it
    fun scalarStoreKeepsHold(): Int { val t = v; if (t != null) { t[0] = 9; val u = v; return u!![0] }; return 0 }
    // the slot's own object stored back into the slot: the value is read before the write (ALIAS_STORE, not a bare fresh root)
    fun storeBack(): Int { val t = v; if (t != null) { v = t; return t[0] }; return 0 }
    // a re-read of a val field across a call that writes nothing
    fun twiceAcrossCall(): Int { val t = w; if (t != null) { sum(t); val u = w; return u!!.size }; return 0 }
}
// loops: the test before the allocation in the body (y holds the previous iteration's object at the test)
fun prevTestFirst(n: Int): Int { var y: IntArray? = null; var acc = 0; for (i in 0 until n) { if (y != null) acc += y[0]; val t = IntArray(1); t[0] = i + 1; y = t }; return acc }
// the allocation in one arm only, the test after the join
fun condAlloc(n: Int): Int { var y: IntArray? = null; var acc = 0; for (i in 0 until n) { if (i % 2 == 0) { val t = IntArray(1); t[0] = i; y = t }; if (y != null) acc += y[0] }; return acc }
// the allocation before a conditional assignment: y may hold an older run
fun staleAssign(n: Int): Int { var y: IntArray? = null; var acc = 0; for (i in 0 until n) { val t = IntArray(1); t[0] = i; if (i % 2 == 0) y = t; if (y != null) acc += y[0] }; return acc }
// two maybe-null locals assigned together in the body (one group at the body's end, split at the head)
fun twoLocals(n: Int): Int { var y: IntArray? = null; var z: IntArray? = null; var acc = 0; for (i in 0 until n) { if (z != null) acc += y!![0]; val t = IntArray(1); t[0] = i + 1; y = t; z = t }; return acc }
// a copy of a nullable parameter tested, the parameter used
fun copyTestParam(a: IntArray?, c: Boolean): Int { val b = if (c) a else null; if (b != null) return sum(a!!); return 0 }
// a parameter reassigned after a copy
fun reassign(a: IntArray?): Int { var p = a; val b = p; p = null; if (b != null) return b.size + (p?.size ?: 0); return -1 }
// a maybe-null passed to a callee that writes it
fun writer(a: IntArray?) { if (a != null) a[0] = 7 }
fun passToWriter(a: IntArray?): Int { writer(a); return a?.get(0) ?: -1 }
// returns of a part of a fresh object and the alen in an index
class O2(var w: IntArray?)
fun partRet(): IntArray? { val o = O2(IntArray(2)); return o.w }
fun alenIdx(a: IntArray?, m: Array<IntArray>): Int { if (a != null) { val t = m[a.size and 1]; t[0] = 1; return t[0] }; return 0 }
