package review

fun inner(k: Boolean): IntArray? = if (k) IntArray(1) else null
fun outer(k: Boolean): IntArray = inner(k)!!
fun outerCast(k: Boolean): IntArray = inner(k) as IntArray
fun passAlong(a: IntArray?): Int = topNullable2(a)
fun topNullable2(a: IntArray?): Int = a?.size ?: -1
class H(var w: IntArray?) {
    fun take(): IntArray = w!!
    fun put(x: IntArray?) { w = x }
}
