// achates-fixture
// source: jvm-spec
// feature: CallChain
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: a chain of five calls, three call results as arguments, an operand kept across calls, a divisor that
// is zero for some inputs, and a chain that alternates int and long.
fun e5(x: Int): Int = x * 7
fun e4(x: Int): Int = e5(x xor 3) + x
fun e3(x: Int): Int = e4(x) - x
fun e2(x: Int): Int = e3(x + 2) * 2
fun e1(x: Int): Int = e2(x) + 1
fun chain(x: Int): Int = e1(x)
fun weigh(a: Int, b: Int, c: Int): Int = a * 100 + b * 10 + c
fun step(x: Int): Int = x * 3 + 1
fun argOrder(x: Int, y: Int, z: Int): Int = weigh(step(x), step(y) - 1, step(z) + e1(z))
fun leftOperand(x: Int, y: Int): Int = x - e1(y) - e1(x)
fun quot(a: Int, b: Int): Int = a / b
fun shrink(b: Int): Int = b - (b / 4) * 4
fun divArgs(a: Int, b: Int): Int = quot(e1(a), shrink(b))
fun m5(x: Int): Long = x * 5L
fun m4(x: Long): Int = x.toInt() + 1
fun m3(x: Int): Long = m4(x * 2L) - 3L
fun m2(x: Long): Int = (m3(x.toInt()) shr 1).toInt()
fun mixedChain(x: Int): Long = m2(m5(x) + 1L).toLong()
