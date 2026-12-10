package review

// Step 0 of M6-T3a: what the pinned kotlinc writes for KD1 to KD4's constructs.

// KD1: data classes
data class P(val a: Int, val b: Int)
data class Q(val a: Long, val f: Boolean)
data class R(val arr: IntArray)
data class N(val p: P)
data class V(var a: Int)
abstract class Base
data class S(val a: Int) : Base()
data class G<T>(val v: T)
data class D2(val a: Int, val b: Int = 2)

fun eqP(p: P, q: P): Boolean = p == q
fun hcP(p: P): Int = p.hashCode()
fun tsP(p: P): String = p.toString()
fun hcQ(q: Q): Int = q.hashCode()
fun hcR(r: R): Int = r.hashCode()
fun hcN(n: N): Int = n.hashCode()
fun hcV(v: V): Int = v.hashCode()
fun comp(p: P): Int { val (x, y) = p; return x - y }
fun copyB(p: P): P = p.copy(b = 3)
fun copyAll(p: P): P = p.copy(1, 2)
fun copyR(r: R): R = r.copy()
fun copyNone(p: P): P = p.copy()

// KD2: companions
class K1 {
    companion object {
        const val C = 5
        val x = 1
        @JvmField val arr = intArrayOf(1, 2)
        fun make(): K1 = K1()
        fun pick(c: Boolean): Int = if (c) 1 else 2
    }
    fun readX(): Int = x
    fun readArr(i: Int): Int = arr[i]
}
class K2 { companion object Factory { val x = 2 } ; fun readX(): Int = x }
class K3 { companion object : java.io.Serializable { val x = 3 } ; fun readX(): Int = x }
interface Marker3a
class K3b { companion object : Marker3a { val x = 3 } ; fun readX(): Int = x }
class K4 { companion object { @JvmField val arr = IntArray(3); init { arr[0] = 7 } } ; fun read(): Int = arr[0] }
class K5 { companion object { var v = 1 } ; fun readV(): Int = v }
class K6 { companion object { lateinit var s: IntArray } ; fun readS(): Int = s[0] }
class K7 { companion object { val x = compute() ; fun compute(): Int = 9 } ; fun readX(): Int = x }
class K8 { private companion object { val x = 8 } ; fun readX(): Int = x }
class K9 { companion object { fun f(a: Int = 1): Int = a } ; fun call(): Int = f() }
class K10 { companion object { @JvmStatic fun g(a: Int): Int = a + 1 ; val x = 10 } ; fun readX(): Int = x }
class K11 { companion object { val now: Long get() = System.nanoTime() } ; fun readNow(): Long = now }
class K12 { companion object { val x = 1 ; val y = x + 1 } ; fun readY(): Int = y }
class K13 { companion object { @JvmField val arr = intArrayOf(4, 5) ; val z = arr.size } ; fun readZ(): Int = z }
class K14 { companion object { val x = 1 } ; init { println(x) } ; fun readX(): Int = x }
class K15 { companion object { val s = "str" } ; fun len(): Int = s.length }
class K16 { companion object { val x = 1 ; val sum: Int ; init { var t = 0; for (i in 0 until 3) t += i; sum = t } } ; fun readSum(): Int = sum }
object O { val x = 1 ; fun f(a: Int = 1): Int = a ; fun readX(): Int = x }
enum class E { A, B; companion object { val n = 2 } }

// KD3: default arguments
fun dflt(a: Int, b: Int = 2): Int = a + b
fun ld(a: Long, d: Double, b: Int = 1): Long = a + b
fun g(a: Int = compute3a()): Int = a
fun compute3a(): Int = 4
fun h(a: Int, b: Int = a * 2): Int = a + b
fun Int.ext(b: Int = 3): Int = this + b
fun many(a: Int = 0, b: Int = 1, c: Int = 2, d: Int = 3): Int = a + b + c + d
class F { fun f(a: Int = 1): Int = a }
open class Op { open fun f(a: Int = 1): Int = a }
class OpSub : Op() { override fun f(a: Int): Int = a + 1 }
abstract class Ab { fun f(a: Int = 1): Int = a }
class C3a(val a: Int, val b: Int = 2) { constructor(s: Long = 1L) : this(s.toInt(), 0) }
interface I3a { fun f(a: Int = 1): Int }
class I3aImpl : I3a { override fun f(a: Int): Int = a }

fun callDflt(): Int = dflt(1)
fun callDfltAll(): Int = dflt(1, 2)
fun callLd(): Long = ld(1L, 2.0)
fun callG(): Int = g()
fun callH(): Int = h(1)
fun callExt(): Int = 1.ext()
fun callMany(): Int = many(c = 5)
fun callF(f: F): Int = f.f()
fun callOpen(o: Op): Int = o.f()
fun callAb(a: Ab): Int = a.f()
fun callCtor(): C3a = C3a(1)
fun callCtor2(): C3a = C3a()
fun callO(): Int = O.f()
fun callI(i: I3a): Int = i.f()
fun callD2(): D2 = D2(1)
