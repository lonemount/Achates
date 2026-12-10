package rd

class G(val w: IntArray?, var v: IntArray?) {
    fun valArg(): Int = if (w != null) sum2(w) else 0
    fun valRet(): Int { val x = w; if (x != null) return sum2(x); return 0 }
    fun varArg(): Int { val x = v ?: return 0; return sum2(x) }
}
fun sum2(a: IntArray): Int = a.size
class H2(private val w: IntArray?) {
    fun privArg(): Int = if (w != null) sum2(w) else 0
}
fun otherObj(g: G): Int = if (g.w != null) sum2(g.w) else 0
