package r3k

// data class of scalars: copy with defaults is copy$default(p, x, y, mask, null)
data class P(val x: Int, val y: Long) {
    constructor() : this(0, 0L)   // for the JVM runner's inputs only (no entry calls it)
}

fun cx(p: P, v: Int): P = p.copy(x = v)
fun cy(p: P, v: Long): P = p.copy(y = v)
fun c0(p: P): P = p.copy()

// top-level defaults, one depending on the other
fun area(w: Int = 3, h: Int = w + 1): Int = w * h
fun a1(): Int = area()
fun a2(h: Int): Int = area(h = h)

// constructor defaults
class Box(val a: Int = 1, val b: Int = 2)
fun mk(v: Int): Box = Box(b = v)

// final member and extension defaults
class F(val k: Int) {
    constructor() : this(0)
    fun m(x: Int = 1): Int = x + k
}
fun fm(f: F): Int = f.m()
fun P.ext(d: Int = 2): Int = x + d
fun fe(p: P): Int = p.ext()

// an open member: its $default tests the last slot
open class O(val k: Int) {
    constructor() : this(0)
    open fun m(x: Int = 1): Int = x + k
}
fun om(o: O): Int = o.m()

// a defaulted reference slot of a value class: the caller passes null there
data class Q(val s: P, val k: Int) {
    constructor() : this(P(), 0)
}
fun qk(q: Q, v: Int): Q = q.copy(k = v)

// companions: the production in D's <clinit>
class K1 {
    companion object {
        @JvmField val T = intArrayOf(4, 5, 6)
        const val C = 9
    }
}
fun k1(i: Int): Int = K1.T[i and 1] + K1.C

class K3 {
    companion object Named {
        @JvmField val V = 11
    }
}
fun k3(i: Int): Int = K3.V + i

data class S2(val a: Int) {
    companion object {
        @JvmField val Z = longArrayOf(7L, -8L)
        @JvmStatic fun gen(seed: Int): S2 = S2(seed)
    }
}
fun s2(p: S2): Long = S2.Z[p.a and 1] + p.a

class K2 {
    companion object {
        val U = 7
    }
}
fun k2(): Int = K2.U

object Obj {
    @JvmField val A = intArrayOf(1, 2)
}
fun ob(i: Int): Int = Obj.A[i and 1]

// KD4: an override of hashCode in a data class
data class H(val a: Int) {
    override fun hashCode(): Int = a * 31
}
fun hh(h: H): Int = h.hashCode()

// the activation through a marker method: a static read, an admitted JDK row and a leaf class, each only in the $default
fun dk(x: Int = K1.T[0]): Int = x + 1
fun cdk(): Int = dk()
fun dm(x: Int = Math.abs(-3)): Int = x * 2
fun cdm(): Int = dm()
fun ln(x: Int = O(5).k): Int = x
fun cln(): Int = ln()

// an @JvmOverloads overload, a private function's $default, and a constructor default after a long (slots 1, 2-3, mask 4, marker 5)
@JvmOverloads fun ov(a: Int, b: Int = 2): Int = a + b
private fun pv(x: Int = 4): Int = x - 1
fun cpv(): Int = pv()
data class DD(val a: Int = 1, val b: Long = 2L)
fun dd(v: Long): DD = DD(b = v)

// a default that calls another function with a default: a marker call inside a marker method
fun inner(y: Int = 2): Int = y * 3
fun outer(x: Int = inner()): Int = x + 1
fun co(): Int = outer()
