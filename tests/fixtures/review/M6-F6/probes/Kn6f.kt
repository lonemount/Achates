// Reviewer probes of M6-F6 (a helper program, no fixture marker): the shapes the six `kotlin` patches move, beside those of
// review/M6-T1a's probes and review/M6-T1b's Kn1b.kt, which run.sh compiles with this file. Judged by tools/Judge6f.java through
// each planted reader (docs/ir-spec.md 6a, KN1 to KN3).
package review6f

// The setter's value (KN1's row `property setterSignature`: the getter's list, then the setter value, `setterParameter.type` or the
// property's `returnType`), beside a value parameter, an extension receiver and a getter's return.
var topNull: IntArray? = null
class Props {
    var w: IntArray? = null
    var named: LongArray? = null
        set(v) { field = v }
    var IntArray?.ext: IntArray?
        get() = this
        set(x) {}
    var u: UInt = 1u
    var ul: ULong = 1uL
    var ub: UByte = 1u
    var us: UShort = 1u
    var uq: UInt? = null
}
fun IntArray?.recv(a: IntArray?): IntArray? = a
fun setLike(a: IntArray?) {}

// Unsigned at every position kind (KU4): parameters, a receiver, returns; a typealias keeps its expanded classifier.
fun uAll(a: UInt, b: ULong, c: UByte, d: UShort): UInt = a
fun UInt.uRecv(x: ULong): ULong = x
typealias Ux = UInt
fun alias(a: Ux): Ux = a

// Hidden parameters (KN2 guard 2): a value-class constructor's marker, an inner class's outer instance, an enum's name and ordinal,
// a suspend function's continuation, a defaults constructor's mask.
class KU(val u: UInt, val b: IntArray?)
class Outer { inner class In(val a: IntArray?) { val s: String? = null } }
class InS { inner class Str(val a: String?) }
enum class E(val a: IntArray?) { X(null) }
enum class Es(val s: String?) { Y(null) }
suspend fun sus(a: IntArray?): IntArray? = a
class Def(val a: IntArray? = null, val u: UInt = 1u)

// Overloads (KN2 guard 1): one name, two descriptors.
fun g(a: IntArray?): Int = 0
fun g(a: LongArray): Int = 0
fun h(a: IntArray?, s: String): Int = 0
fun h(a: IntArray, t: Any): Int = 0

// Round 2: one JVM name shared by a function and a property's accessor (KN1 walks functions, then constructors, then properties, so
// by name alone a function is the first recorded signature): the getter getR()Ljava/lang/Object; read with getR()'s values gets
// ret:nullable, setW([I)V and getV()[I meet guard 2. Written with the property first in the source.
class Cross {
    val r: Any get() = ""
    fun getR(): String? = null
    fun setW(a: IntArray?, b: Int) {}
    var w: IntArray = IntArray(0)
    fun getV(a: IntArray?): IntArray? = a
    var v: IntArray? = null
}
