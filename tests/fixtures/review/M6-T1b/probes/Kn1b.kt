package review1b

// Round 1 of M6-T1b's review: member shapes beside review/M6-T1a's probes, read by the production reader (achates.kotlin.MetadataFacts)
// and by the text's reading (tools/Reader1b.java over review/M6-T1a's tools/Facts.java). No fixture marker.

// interface members with bodies (the pinned kotlinc's default -jvm-default) and their implementation
interface Dflt { fun d(a: IntArray?): Int = a?.size ?: 0; val dp: IntArray? get() = null }
class DfltImpl : Dflt
// a sealed class: its constructor and a subclass's
sealed class Sh(val a: IntArray?)
class Sq(a: IntArray?) : Sh(a)
// @JvmOverloads copies
class Ov @JvmOverloads constructor(val a: IntArray?, val n: Int = 0) {
    @JvmOverloads fun f(b: IntArray?, m: Int = 1, c: IntArray? = null): Int = m + (b?.size ?: 0) + (c?.size ?: 0)
}
// lateinit: a non-null type whose field is null before its first write
class Late { lateinit var arr: IntArray; fun ok(): Boolean = this::arr.isInitialized }
// definitely non-null and nullable type parameters
fun <T> dnn(x: T & Any, y: T?): Int = if (y == null) 0 else x.hashCode()
class GenC<T>(val t: T?) { fun g(x: T?, y: T): T? = x ?: y; var gv: T? = null }
// type aliases (expanded at the value)
typealias IA = IntArray?
typealias UI = UInt
typealias AI = Array<out Int?>
fun ta(a: IA, u: UI, v: AI): IA = if (v.isEmpty()) a else null
fun taN(u: UI?): UI = u ?: 1u
// projections and arrays of unsigned arrays
fun proj(a: Array<out Int?>, b: Array<in Int>, c: Array<*>, d: Array<UIntArray>?, e: Array<out Array<UInt>>): Int = a.size + b.size + c.size + (d?.size ?: 0) + e.size
// a value class: members, mangled names, properties of its type
@JvmInline value class VB(val a: IntArray?) { fun m(b: IntArray?): Int = b?.size ?: 0; val sz: Int get() = a?.size ?: 0 }
fun mangled(v: VB, b: IntArray?): Int = v.sz + (b?.size ?: 0)
fun mangledN(v: VB?, b: IntArray?): Int = (v?.sz ?: 0) + (b?.size ?: 0)
class HasVB(var v: VB, var vn: VB?)
// extension properties, a renamed top-level function
val IntArray?.szE: Int get() = this?.size ?: 0
var UInt.uprop: UInt
    get() = this
    set(value) {}
@JvmName("renamedTop") fun named(a: IntArray?): IntArray? = a
// a data class
data class Dc(val a: IntArray?, val u: UInt?)
// a companion's @JvmStatic function and property, and @JvmField
class Co { companion object { @JvmStatic fun cs(a: IntArray?): Int = a?.size ?: 0; @JvmStatic var cp: IntArray? = null; @JvmField var cf: IntArray? = null } }
// an object's properties
object O1 { var op: IntArray? = null; val ov: UInt = 1u }
// delegation to another property, and a local delegated property
class Del { var backing: IntArray? = null; var byOther: IntArray? by this::backing }
fun localDel(a: IntArray?): Int { val l by lazy { a }; return l?.size ?: 0 }
// a fun interface
fun interface Fi { fun call(a: IntArray?): IntArray? }
// Unit? and Nothing?
fun nn(a: Unit?, b: IntArray?): Nothing? = if (a == null && b == null) null else null
// abstract members
abstract class Ab { abstract fun ab(a: IntArray?): Int; abstract var av: IntArray? }
// an inline function with a reified type parameter
inline fun <reified T> reif(a: IntArray?): Int = a?.size ?: 0
// unsigned at every width, as fields, parameters and results
class Uw(var b: UByte, var s: UShort, var i: UInt, var l: ULong, var bn: UByte?, var ln: ULong?)
fun uret(x: UByte, y: UShort?): ULong = x.toULong() + (y?.toULong() ?: 0uL)
fun uretN(): UShort? = null
// an override with a narrower return (and its bridge)
open class Base { open fun r(a: IntArray?): Any? = null }
class Derived : Base() { override fun r(a: IntArray?): IntArray? = a }
// a private property with default accessors
class Priv { private var p: IntArray? = null; fun use(): Int = p?.size ?: 0 }
// const and @JvmField at the top level
const val KONST = 3
@JvmField val jfTop: IntArray? = null
// a value class over a primitive, as a field, nullable and not
@JvmInline value class PV(val x: Int)
class HasPV(var p: PV, var pn: PV?)
// a property with an explicit setter parameter type
class Sp { var s: IntArray? = null
        set(value: IntArray?) { field = value } }
