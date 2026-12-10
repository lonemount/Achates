package probe

sealed class Shape {
  class Circle(val r: Int) : Shape()
  class Rect(val w: Int, val h: Int) : Shape()
  object Empty : Shape()
}

sealed interface Op
class Add(val a: Int) : Op
class Neg : Op

fun area(s: Shape): Int = when (s) {
  is Shape.Circle -> 3 * s.r * s.r
  is Shape.Rect -> s.w * s.h
  Shape.Empty -> 0
}

fun apply(o: Op, x: Int): Int = when (o) {
  is Add -> x + o.a
  is Neg -> -x
}

data class P(val x: Int, val y: Int)

fun moved(p: P): P = p.copy(x = p.x + 1)
fun sum(p: P): Int { val (a, b) = p; return a + b }

fun dflt(a: Int, b: Int = 7): Int = a * b
fun useDflt(a: Int): Int = dflt(a)

fun elvis(a: IntArray?): Int = a?.size ?: -1
fun bang(a: IntArray?): Int = a!!.size
fun letIt(a: IntArray?): Int = a?.let { it[0] } ?: 0

fun ua(a: UInt, b: UInt): UInt = a + b
fun ud(a: UInt, b: UInt): UInt = a / b
fun ur(a: ULong, b: ULong): ULong = a % b
fun uc(a: UInt, b: UInt): Boolean = a < b
fun ul(a: UInt): Long = a.toLong()
fun un(a: UInt?): Int = if (a == null) 0 else 1

class K {
  companion object {
    const val C = 5
    val D = 6
  }
  fun get(): Int = C + D
}

class L { lateinit var arr: IntArray; fun n(): Int = arr.size }
