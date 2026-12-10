package review2

// Round 2 of step 0: KN1's lists and KN2's three guards and type table (plan/M6-tasks.md, "Task 1: the design", decision M6-T1a-r1),
// read by tools/Facts.java as the text writes them. No fixture marker: the reason codes are the text's to name.

// KN2's type table: `kotlin/Array<T>` to `[` and T's; kotlin/Int to I; a value class to its underlying type.
fun arrInt(a: Array<Int>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrBool(a: Array<Boolean>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrUInt(a: Array<UInt>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrArr(a: Array<IntArray?>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrArrN(a: Array<IntArray>?, b: IntArray?): Int = (a?.size ?: 0) + (b?.size ?: 0)
@JvmInline value class Box(val a: IntArray?)
@JvmInline value class PBox(val x: Int)
@JvmInline value class RBox(val r: Rec?)
class Rec(val n: Int)
fun arrBox(a: Array<Box>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun pboxN(p: PBox?, b: IntArray?): Int = (p?.x ?: 0) + (b?.size ?: 0)
fun pbox(p: PBox, b: IntArray?): Int = p.x + (b?.size ?: 0)
fun rboxN(p: RBox?, b: IntArray?): Int = (p?.r?.n ?: 0) + (b?.size ?: 0)
fun rbox(p: RBox, b: IntArray?): Int = (p.r?.n ?: 0) + (b?.size ?: 0)
fun boxedInt(n: Int?, b: IntArray?): Int = (n ?: 0) + (b?.size ?: 0)
fun unitParam(u: Unit, b: IntArray?): Int = b?.size ?: 0
fun unitRet(b: IntArray?): Unit? = if (b == null) null else Unit
fun nothingRet(b: IntArray?): Nothing = throw IllegalStateException()
fun <T : IntArray?> genBound(x: T): Int = x?.size ?: 0
fun va(vararg a: IntArray?): Int = a.size
fun va2(b: IntArray?, vararg a: IntArray): Int = (b?.size ?: 0) + a.size
fun fnParam(f: (IntArray?) -> Int, b: IntArray?): Int = f(b)
fun recNull(r: Rec?, b: IntArray?): Int = (r?.n ?: 0) + (b?.size ?: 0)
fun Box.extOnBox(b: IntArray?): Int = (a?.size ?: 0) + (b?.size ?: 0)
fun PBox.extOnPBox(b: IntArray?): Int = x + (b?.size ?: 0)
fun outerF(k: IntArray?): Int {
    fun loc(a: IntArray?): Int = (k?.size ?: 0) + (a?.size ?: 0)
    return loc(k)
}

// KN1's lists: a property's setter (`setterParameter`), a property with getter and setter, a delegated one.
class Props(var dv: IntArray?, val cv: IntArray?) {
    var ds: IntArray? = null
        set(v) { field = v }
    var dg: IntArray? = null
        get() = field
    internal fun intMember(a: IntArray?): Int = a?.size ?: 0
    private var priv: IntArray? = null
    fun usePriv(): Int { priv = dv; return priv?.size ?: 0 }
    @JvmField var jf: IntArray? = null
}
var top: IntArray? = null
val topV: IntArray? = null
class HolderA<T : IntArray?>(val v: T) { fun get(): T = v }
class Gen<T>(val v: T)
enum class En(val a: IntArray?) { X(null), Y(intArrayOf(1)) }
object Ob { @JvmStatic fun sf(a: IntArray?): Int = a?.size ?: 0; @JvmStatic var sp: IntArray? = null; fun inst(a: IntArray?): Int = a?.size ?: 0 }
class WithSecondary(val a: IntArray?) { constructor(a: IntArray?, n: Int) : this(a) { } constructor() : this(null, 0) }
class Dflt(val a: IntArray? = null, val n: Int = 0)
class Captures(val k: IntArray?) { fun mk(): Any { val local = k; return object { fun get(): IntArray? = local } } }
fun arrPBox(a: Array<PBox>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrIntN(a: Array<Int?>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun arrRec(a: Array<Rec>, b: IntArray?): Int = a.size + (b?.size ?: 0)
class Pt2(val x: Int, val q: Rec?) { fun qn(): Int = q?.n ?: -1 }
class HolderV<T : Rec?>(val v: T) { fun n(): Int = v?.n ?: -1 }
class Acc { @get:JvmName("fetch") @set:JvmName("stash") var w: IntArray? = null }
fun arrNull(a: Array<IntArray>?, b: IntArray?): Int = (a?.size ?: 0) + (b?.size ?: 0)
fun longArr(a: LongArray?, c: CharArray?, z: BooleanArray?, u: UInt, s: UShort): Int = (a?.size ?: 0) + (c?.size ?: 0) + (z?.size ?: 0) + u.toInt() + s.toInt()
fun uArr(a: UIntArray?, b: IntArray?): Int = (a?.size ?: 0) + (b?.size ?: 0)
fun nested(a: Array<Array<IntArray>>?, b: IntArray?): Int = (a?.size ?: 0) + (b?.size ?: 0)
