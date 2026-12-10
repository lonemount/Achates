package review

fun topNullable(a: IntArray?): Int = a?.size ?: -1
fun IntArray?.ext(i: Int): Int = this?.get(i) ?: -1
@JvmName("renamed") fun jvmName(a: IntArray?): Int = a?.size ?: -2
internal fun internalFn(a: IntArray?): Int = a?.size ?: -3
fun unsignedParam(a: UInt, b: IntArray?): Int = (a.toInt()) + (b?.size ?: 0)
@JvmOverloads fun overloads(a: IntArray? = null, b: Int = 0): Int = (a?.size ?: 0) + b
suspend fun susp(a: IntArray?): Int = a?.size ?: 0
fun <T> generic(x: T): T = x
fun <T : Any> genericNN(x: T?): T? = x
typealias NIA = IntArray?
fun aliased(a: NIA): Int = a?.size ?: 0
fun platformRet(): IntArray = java.util.Arrays.copyOf(intArrayOf(1), 1)
fun platformRet2() = java.util.Arrays.copyOf(intArrayOf(1), 1)
@JvmSynthetic fun synth(a: IntArray?): Int = a?.size ?: 0
fun varargs(vararg a: IntArray?): Int = a.size
fun withLet(a: IntArray?): Int = a?.let { it[0] } ?: 0
fun bang(a: IntArray?): Int = a!![0]
fun nullRet(k: Boolean): IntArray? = if (k) IntArray(1) else null
fun aliasK(a: IntArray?, k: Boolean): Int {
    val x: IntArray?
    val y: IntArray?
    if (k) { x = a; y = null } else { x = null; y = a }
    return if (x != null) y!![0] else 0
}
fun copyThenTest(a: IntArray?): Int {
    val b = a
    if (a == null) return -1
    return b.size
}

class K(val a: IntArray?, @JvmField var b: IntArray?) {
    var w: IntArray? = null
    lateinit var l: IntArray
    val lz: IntArray? by lazy { null }
    fun m(x: IntArray?): IntArray? = x
    fun readW(): Int = w?.size ?: -1
    inner class In(val q: IntArray?)
    companion object {
        val cw: IntArray? = null
        @JvmField val jf: IntArray? = null
        @JvmStatic fun cf(a: IntArray?): Int = a?.size ?: 0
    }
}
object O {
    @JvmStatic fun of(a: IntArray?): Int = a?.size ?: 0
    fun oi(a: IntArray?): Int = a?.size ?: 0
}
interface I { fun f(a: IntArray?): Int = a?.size ?: 0 }
class Impl : I
enum class E(val a: IntArray?) { X(null) }
@JvmInline value class Box(val a: IntArray?)
fun boxParam(b: Box): Int = b.a?.size ?: -1
@JvmInline value class NBox(val a: IntArray)
fun nboxParam(b: NBox?): Int = b?.a?.size ?: -1
data class D(val a: IntArray?, val n: Int)
class Dflt(val a: IntArray? = null)
