// achates-fixture
// source: pitfall
// feature: PitDivZeroInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 idiv, irem): a zero divisor throws ArithmeticException, also when the dividend is 0
// (`0 / 0`) and also for `%`. The exception class is what the comparison sees (D11). The constant-divisor functions keep the
// division: kotlinc warns and does not fold it.
fun div(a: Int, b: Int): Int = a / b
fun rem(a: Int, b: Int): Int = a % b
fun divByZero(a: Int): Int = a / 0
fun remByZero(a: Int): Int = a % 0
fun zeroDiv(b: Int): Int = 0 / b
fun zeroRem(b: Int): Int = 0 % b
