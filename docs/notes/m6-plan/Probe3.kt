package probe3

sealed class S
class A(val v: Int) : S()
class B(val w: Int) : S()

fun two(s: S): Int = when (s) {
  is A -> s.v
  is B -> s.w
}
fun withElse(s: S): Int = when (s) {
  is A -> s.v
  else -> 0
}
fun ifIs(s: S): Int = if (s is A) s.v else 0
fun three(s: S, t: Int): Int = when {
  s is A -> s.v
  t > 0 -> t
  else -> 1
}
