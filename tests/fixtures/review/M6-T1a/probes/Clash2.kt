package review
class Clash2 {
    val x: IntArray? = null
    @JvmName("getX") fun foo(): IntArray? = null
}
class Clash3 {
    fun g(a: IntArray?): Int = 0
    companion object { @JvmStatic fun g(a: IntArray): Int = 1 }
}
