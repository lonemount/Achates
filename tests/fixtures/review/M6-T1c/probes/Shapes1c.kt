// Reviewer probe for M6-T1c, round 1 (docs/reviews/M6-T1c.md, "Round 1"); no fixture marker: run.sh compiles it with the install's
// kotlinc and lifts every concrete method with `achates extract --compiler kotlinc --closure`, then holds each lifted method's and
// each class record's flags against main's reader (tools/Dump1c.java, KN1 to KN3) placed after the IR's `this` (tools/judge1c.py).
// The shapes are the ones where a lifter can place a fact on the wrong slot or the wrong member, or read the wrong class's
// metadata: a receiver before a wide slot, extension and dispatch receivers, constructors (primary, secondary, inner, value
// class), accessors and backing fields (default and custom setters, @JvmField, lateinit, delegated, overridden), companion and
// object members (@JvmStatic copies, static fields), overrides that narrow a return, mangled names (internal, value class,
// unsigned), $default and @JvmOverloads copies, @JvmName, type aliases, bounded type parameters, local functions, arrays of arrays.
package review1c

class Box(var row: IntArray?, val fixed: IntArray, var bits: UInt, val wide: ULong) {
    var late: IntArray? = null
    @JvmField var jf: IntArray? = null
    lateinit var li: IntArray
    var custom: IntArray? = null
        set(value) { field = value ?: IntArray(1) }
    val del: IntArray? by lazy { null }

    constructor(a: IntArray?) : this(a, IntArray(1), 1u, 2uL)

    fun member(w: Long, a: IntArray?, n: Int): IntArray? = a
    fun wideFirst(w: Long, d: Long, a: LongArray?): LongArray? = a ?: LongArray(w.toInt() + d.toInt())
    fun self(): Box? = this
    fun take(b: Box?): Int = if (b == null) 0 else b.fixed.size
    fun IntArray?.memberExt(n: Int): Int = (this?.size ?: 0) + n

    companion object {
        @JvmStatic fun cs(a: IntArray?): IntArray? = a
        fun cm(a: IntArray?): IntArray? = a
        @JvmField var cf: IntArray? = null
    }
}

object Obj {
    @JvmStatic fun os(a: IntArray?): Int = a?.size ?: 0
    fun om(a: IntArray?): Int = a?.size ?: 0
    var ov: IntArray? = null
}

open class Base(open val r: IntArray?) {
    open fun f(a: IntArray?): IntArray? = a
    open fun g(a: IntArray): Int = a.size
}

class Sub(override val r: IntArray) : Base(r) {
    override fun f(a: IntArray?): IntArray = a ?: IntArray(2)
    override fun g(a: IntArray): Int = a.size + 1
}

class Outer(val o: IntArray?) {
    inner class In(val a: IntArray?) {
        fun h(b: IntArray?): IntArray? = b ?: a ?: o
    }
}

data class Pair1c(val a: IntArray?, val n: Int, val b: Box?)

@JvmInline value class VArr(val v: IntArray)
@JvmInline value class VUInt(val u: UInt)

fun vUnboxed(x: VArr): IntArray = x.v
fun vNullable(x: VArr?): Int = x?.v?.size ?: -1
fun vUInt(x: VUInt): UInt = x.u

fun top(a: IntArray?, b: IntArray, n: Long): IntArray? = if (n > 0) a else b
fun IntArray?.ext(n: Long): Int = (this?.size ?: -1) + n.toInt()
fun Box?.boxExt(): Int = this?.fixed?.size ?: 0
fun unsignedSlots(b: UByte, s: UShort, i: UInt, l: ULong): ULong = l + i + s + b
fun uret(): UInt = 7u
fun uarr(a: UIntArray?): Int = a?.size ?: 0
fun withDefault(a: IntArray? = null, n: Int = 0): Int = (a?.size ?: 0) + n
@JvmOverloads fun overloads(a: IntArray?, n: Int = 1): Int = (a?.size ?: 0) + n
@JvmName("renamed") fun named(a: IntArray?): IntArray? = a
internal fun intern(a: IntArray?): IntArray? = a
private fun priv(a: IntArray?): Int = a?.size ?: 0
fun callsPriv(a: IntArray?): Int = priv(a)

typealias Arr1c = IntArray?
fun aliased(a: Arr1c): Arr1c = a

fun nested(a: Array<IntArray?>?): Int = a?.size ?: 0
fun twoD(a: Array<IntArray>?): Int = a?.size ?: 0
fun <T : IntArray?> bounded(t: T): T = t
fun local(a: IntArray?): Int {
    fun loc(b: IntArray?): Int = b?.size ?: 0
    return loc(a)
}
fun others(x: LongArray?, y: ByteArray?, z: BooleanArray?, c: CharArray?, s: ShortArray?): Int =
    (x?.size ?: 0) + (y?.size ?: 0) + (z?.size ?: 0) + (c?.size ?: 0) + (s?.size ?: 0)
fun retBox(): Box? = null
fun mkBox(): Box = Box(null)
fun readRow(b: Box): Int = b.row?.size ?: 0
fun storeRow(b: Box, a: IntArray?) { b.row = a }
fun storeJf(b: Box) { b.jf = null }
fun callMember(b: Box, a: IntArray?): IntArray? = b.member(1L, a, 2)
fun callCs(a: IntArray?): IntArray? = Box.cs(a)
fun callSub(s: Sub, a: IntArray?): IntArray = s.f(a)
fun mkIn(o: Outer, a: IntArray?): Outer.In = o.In(a)

sealed class Sealed1c(val s: IntArray?) {
    class VarA(val a: IntArray?) : Sealed1c(a)
    class VarB(val b: IntArray) : Sealed1c(null)
}

class Hidden1c {
    private var p: IntArray? = null
    @get:JvmName("fetchQ") var q: IntArray? = null
    fun usesP(a: IntArray?): Int { p = a; return p?.size ?: 0 }
}

class DefCtor(val a: IntArray? = null, val n: Int = 3)

val IntArray?.sz: Int get() = this?.size ?: 0
var Box.rowOrEmpty: IntArray?
    get() = row
    set(value) { row = value }
fun va(vararg a: Int): Int = a.size
fun vaRows(vararg a: IntArray?): Int = a.size
fun mkDef(a: IntArray?): DefCtor = DefCtor(a)
