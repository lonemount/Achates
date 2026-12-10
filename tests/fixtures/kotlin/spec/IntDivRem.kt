// achates-fixture
// source: jvm-spec
// feature: IntDivRem
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int

package spec

// Twin of the Java file: idiv and irem on Int, including a zero divisor (ArithmeticException) and MIN / -1, which does not throw
// and wraps to MIN (MIN % -1 is 0). `divZero` and `remZero` divide by the constant 0: kotlinc keeps the division and warns.
fun div(a: Int, b: Int): Int = a / b
fun rem(a: Int, b: Int): Int = a % b
fun divConst(a: Int): Int = a / 7
fun remConst(a: Int): Int = a % 7
fun divMinusOne(a: Int): Int = a / -1
fun remMinusOne(a: Int): Int = a % -1
fun divZero(a: Int): Int = a / 0
fun remZero(a: Int): Int = a % 0
