package r2

// Probes for the redesign after step 0's round 2 (F2 to F4): variance and star inside Array, a scalar or a value class
// returned by an override of a generic member, default setters with a visibility or an annotation, a lateinit setter.
class Rec(val n: Int)
@JvmInline value class PBox(val x: Int)
@JvmInline value class NBox(val a: IntArray)
fun inArr(a: Array<in Rec>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun outArr(a: Array<out Rec>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun starArr(a: Array<*>, b: IntArray?): Int = a.size + (b?.size ?: 0)
fun outPrim(a: Array<out IntArray?>, b: IntArray?): Int = a.size + (b?.size ?: 0)
interface G<T> { fun get(b: IntArray?): T; fun put(x: T, b: IntArray?) }
class GI : G<Int> { override fun get(b: IntArray?): Int = 1; override fun put(x: Int, b: IntArray?) {} }
class GP : G<PBox> { override fun get(b: IntArray?): PBox = PBox(1); override fun put(x: PBox, b: IntArray?) {} }
class GN : G<NBox?> { override fun get(b: IntArray?): NBox? = null; override fun put(x: NBox?, b: IntArray?) {} }
abstract class Base { abstract fun f(b: IntArray?): Any }
class Cov : Base() { override fun f(b: IntArray?): Int = 2 }
class Props {
    var priv: IntArray? = null
        private set
    var ann: IntArray? = null
        set(@Suppress("UNUSED") value) { field = value }
    lateinit var late: IntArray
    var dflt: IntArray? = null
}
