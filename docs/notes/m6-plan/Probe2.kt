package probe2

class Q(val n: Int) {
  fun f(a: Int, b: Int = 1): Int = a + b + n
}
fun callQ(q: Q): Int = q.f(3)

class R(var arr: IntArray?) {
  fun len(): Int = arr?.size ?: 0
}
fun mk(n: Int): IntArray? = if (n < 0) null else IntArray(n)
fun first(a: Array<IntArray>?): Int = a?.get(0)?.get(0) ?: -1
