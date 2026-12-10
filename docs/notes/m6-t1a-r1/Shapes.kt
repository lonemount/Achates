package rd

fun sum(a: IntArray): Int { var s = 0; for (x in a) s += x; return s }
fun elvisSize(a: IntArray?): Int = a?.size ?: -1
fun elvisRet(a: IntArray?): Int { val b = a ?: return -1; return sum(b) }
fun bangArg(a: IntArray?): Int = sum(a!!)
fun letArg(a: IntArray?): Int = a?.let { sum(it) } ?: 0
fun alsoW(a: IntArray?): Int = a?.also { it[0] = 1 }?.size ?: 0
fun runF(a: IntArray?): Int = a?.run { size } ?: 0
fun smart(a: IntArray?): Int { if (a != null) return sum(a); return 0 }
fun localNull(n: Int): Int { var t: IntArray? = null; if (n > 0) t = IntArray(n); return t?.size ?: 0 }
fun mk(n: Int): IntArray? = if (n > 0) IntArray(n) else null
fun useMk(n: Int): Int = mk(n)?.size ?: -1
fun mkOrEmpty(n: Int): IntArray = mk(n) ?: IntArray(0)
fun prev(n: Int): Int { var y: IntArray? = null; var acc = 0; for (i in 0 until n) { val t = IntArray(1); if (y != null) acc += y[0]; t[0] = i + 1; y = t }; return acc }
fun copyArg(a: IntArray?): IntArray? = a?.copyOf()
class F(val w: IntArray?, var v: IntArray?) {
    fun twiceVal(): Int = if (w != null) w.size else 0
    fun twiceVar(): Int = v?.size ?: 0
    fun setV(n: Int) { v = if (n > 0) IntArray(n) else null }
    fun clearV() { v = null }
}
