// achates-fixture
// source: jvm-spec
// feature: TvDivTwice
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-effect-order, pitfall:div-zero

package spec

// Twin of the Java file (M12-F1): a divisor checked twice, and two throwing checks in one expression.
fun twice(a: Int, c: Int, b: Int): Int = a / b + c % b
fun thrice(a: Int, b: Int): Int = a / b / b
fun two(a: Int, b: Int, c: Int, d: Int): Int = a / b + c / d
fun twoLong(a: Long, b: Long, c: Long, d: Long): Long = a / b - c % d
fun viaCond(a: Int, b: Int): Int = if (a / b > 0) a % b else 0
fun constant(a: Int): Int = a / 2 + a % 3
fun guarded(a: Int, b: Int): Int = if (b != 0 && a / b > 1) 1 else 0
