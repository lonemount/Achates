// achates-fixture
// source: pitfall
// feature: PitSubOverflowInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall

// Twin of the Java file. Pitfall: Int subtraction wraps: MIN - 1 == MAX, 0 - MIN == MIN.
fun sub(a: Int, b: Int): Int = a - b
fun subOne(a: Int): Int = a - 1
fun fromZero(b: Int): Int = 0 - b
fun subMax(a: Int): Int = a - Int.MAX_VALUE
fun subMin(a: Int): Int = a - Int.MIN_VALUE
