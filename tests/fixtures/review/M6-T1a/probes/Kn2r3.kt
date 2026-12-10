package review3

// Round 3 of step 0 (docs/reviews/M6-T1a.md, "Step 0, round 3"): the forms KN2's compared sets might lack, compiled by the install's
// kotlinc with the fixture flags and read by tools/Facts.java (expected/facts.txt): a scalar, an unsigned type, Unit, a value class
// or an array returned by an override of a member typed Number, Comparable, Serializable, Any or a type parameter; generic
// instantiations at parameters and properties (in and invariant positions); constructors with a value-class or unsigned parameter
// (kotlinc adds a DefaultConstructorMarker: the arity refuses them, R3-N1); bounds, varargs, receivers, fields, Nothing?, a value
// class over Int?, @JvmName accessors, a data class, an enum, an object, every box. No fixture marker.
@JvmInline value class PB(val x: Int)
@JvmInline value class UB(val u: UInt)
class Rec(val n: Int)
interface N { fun f(b: IntArray?): Number }
class CN : N { override fun f(b: IntArray?): Int = 1 }
interface CI { fun g(b: IntArray?): Comparable<Int> }
class CC : CI { override fun g(b: IntArray?): Int = 1 }
interface S { fun h(b: IntArray?): java.io.Serializable }
class CS : S { override fun h(b: IntArray?): Int = 1 }
interface AnyR { fun r(b: IntArray?): Any }
class VA : AnyR { override fun r(b: IntArray?): PB = PB(1) }
class UA : AnyR { override fun r(b: IntArray?): UInt = 1u }
class AA : AnyR { override fun r(b: IntArray?): IntArray = IntArray(1) }
class UnA : AnyR { override fun r(b: IntArray?) {} }
class BA : AnyR { override fun r(b: IntArray?): Boolean = true }
class LA : AnyR { override fun r(b: IntArray?): Long = 1L }
interface CU { fun c(b: IntArray?): Comparable<UInt> }
class UC : CU { override fun c(b: IntArray?): UInt = 1u }
interface G<T> { fun p(x: T, b: IntArray?); fun q(b: IntArray?): T; val v: T; var w: T }
class GI : G<Int> { override fun p(x: Int, b: IntArray?) {}; override fun q(b: IntArray?): Int = 1; override val v: Int = 1; override var w: Int = 2 }
class GU : G<UInt> { override fun p(x: UInt, b: IntArray?) {}; override fun q(b: IntArray?): UInt = 1u; override val v: UInt = 1u; override var w: UInt = 2u }
class GUnit : G<Unit> { override fun p(x: Unit, b: IntArray?) {}; override fun q(b: IntArray?): Unit = Unit; override val v: Unit = Unit; override var w: Unit = Unit }
class GA : G<IntArray> { override fun p(x: IntArray, b: IntArray?) {}; override fun q(b: IntArray?): IntArray = IntArray(1); override val v: IntArray = IntArray(1); override var w: IntArray = IntArray(1) }
class GB : G<Boolean?> { override fun p(x: Boolean?, b: IntArray?) {}; override fun q(b: IntArray?): Boolean? = null; override val v: Boolean? = null; override var w: Boolean? = null }
class GP : G<PB> { override fun p(x: PB, b: IntArray?) {}; override fun q(b: IntArray?): PB = PB(1); override val v: PB = PB(1); override var w: PB = PB(2) }
class GUB : G<UB> { override fun p(x: UB, b: IntArray?) {}; override fun q(b: IntArray?): UB = UB(1u); override val v: UB = UB(1u); override var w: UB = UB(2u) }
class GAI : G<Array<Int>> { override fun p(x: Array<Int>, b: IntArray?) {}; override fun q(b: IntArray?): Array<Int> = arrayOf(1); override val v: Array<Int> = arrayOf(1); override var w: Array<Int> = arrayOf(2) }
interface Sink<in T> { fun put(x: T, b: IntArray?) }
class SI : Sink<Int> { override fun put(x: Int, b: IntArray?) {} }
class SU : Sink<UInt> { override fun put(x: UInt, b: IntArray?) {} }
class SUnit : Sink<Unit> { override fun put(x: Unit, b: IntArray?) {} }
// constructors with a value-class or unsigned parameter
class KU(val u: UInt, val b: IntArray?)
class KP(val p: PB, val b: IntArray?)
class KPN(val p: PB?, val b: IntArray?)
class KUN(val u: UInt?, val b: IntArray?)
// bounds and varargs
fun <T : Int> bInt(x: T, b: IntArray?): Int = b?.size ?: 0
fun <T : UInt> bUInt(x: T, b: IntArray?): Int = b?.size ?: 0
fun <T : Int?> bIntN(x: T, b: IntArray?): Int = b?.size ?: 0
fun vInt(vararg x: Int, b: IntArray?): Int = b?.size ?: 0
fun vIntN(vararg x: Int?, b: IntArray?): Int = b?.size ?: 0
fun vUInt(vararg x: UInt, b: IntArray?): Int = b?.size ?: 0
fun vArr(vararg x: IntArray, b: IntArray?): Int = b?.size ?: 0
fun vUnit(vararg x: Unit, b: IntArray?): Int = b?.size ?: 0
// receivers
fun Int.extI(b: IntArray?): Int = b?.size ?: 0
fun Int?.extIN(b: IntArray?): Int = b?.size ?: 0
fun UInt.extU(b: IntArray?): Int = b?.size ?: 0
fun UInt?.extUN(b: IntArray?): Int = b?.size ?: 0
fun Unit.extUnit(b: IntArray?): Int = b?.size ?: 0
fun Int.Companion.extC(b: IntArray?): Int = b?.size ?: 0
fun PB.extP(b: IntArray?): Int = b?.size ?: 0
fun PB?.extPN(b: IntArray?): Int = b?.size ?: 0
fun UB.extUB(b: IntArray?): Int = b?.size ?: 0
fun UB?.extUBN(b: IntArray?): Int = b?.size ?: 0
// fields
class Fl { var i: Int = 0; var iN: Int? = null; var u: UInt = 0u; var uN: UInt? = null; var un: Unit = Unit; var unN: Unit? = null; var ub: UB = UB(1u); var ubN: UB? = null; var pb: PB = PB(1); var pbN: PB? = null; var ai: Array<Int> = arrayOf(1); var aiN: Array<Int?> = arrayOf(1); @JvmField var jf: Int? = null; companion object { const val KC = 2 } }
// Nothing and Nothing?
fun nothingN(x: Nothing?, b: IntArray?): Int = b?.size ?: 0
// a value class over a nullable Int, and over Unit
@JvmInline value class IN(val i: Int?)
fun inP(x: IN, b: IntArray?): Int = b?.size ?: 0
fun inPN(x: IN?, b: IntArray?): Int = b?.size ?: 0
// a property whose getter is renamed and an Int? setter
class RP { var x: Int? = null
    @JvmName("gx") get
    @JvmName("sx") set }
// data class with Int? and UInt
data class D(val i: Int?, val u: UInt, val b: IntArray?)
// an enum with an Int
enum class E(val k: Int) { A(1) }
// an object with @JvmStatic Int
object Ob { @JvmStatic fun s(x: Int, b: IntArray?): Int = b?.size ?: 0; @JvmStatic var sp: Int? = null }
// a Long/Char/Short/Byte nullable
fun boxes(a: Long?, b: Char?, c: Short?, d: Byte?, e: Boolean?, f: Float?, g: Double?): Int = 0
fun fd(f: Float, d: Double, b: IntArray?): Int = b?.size ?: 0
// inline functions with reified
inline fun <reified T> rf(x: Int, b: IntArray?): Int = b?.size ?: 0
// tailrec, operator, infix
tailrec fun tr(n: Int, b: IntArray?): Int = if (n == 0) 0 else tr(n - 1, b)
// Unit-returning interface method with DefaultImpls
interface I { fun d(b: IntArray?): Int = b?.size ?: 0; val pv: Int get() = 1 }
class II : I
// an abstract class member that returns Comparable<*>
interface CS2 { fun cs(b: IntArray?): Comparable<*> }
class CCS : CS2 { override fun cs(b: IntArray?): Int = 1 }
interface NumI { fun n(b: IntArray?): Number? }
class CNN : NumI { override fun n(b: IntArray?): Int? = null }
interface RefI<T : Any> { fun rf(b: IntArray?): T? }
class CRI : RefI<Int> { override fun rf(b: IntArray?): Int? = null }
class CRU : RefI<UInt> { override fun rf(b: IntArray?): UInt? = null }
class CRUnit : RefI<Unit> { override fun rf(b: IntArray?): Unit? = null }
