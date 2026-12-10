// achates-fixture
// source: jvm-spec
// feature: ConvL2I
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: l2i, truncation to the low 32 bits, which can change the sign. `roundTrip` goes Int to Long to Int.
fun narrow(x: Long): Int = x.toInt()
fun narrowSum(a: Long, b: Long): Int = (a + b).toInt()
fun sumNarrow(a: Long, b: Long): Int = a.toInt() + b.toInt()
fun highWord(x: Long): Int = (x ushr 32).toInt()
fun highWordSigned(x: Long): Int = (x shr 32).toInt()
fun roundTrip(x: Int): Int = x.toLong().toInt()
fun narrowConst(x: Long): Int = (x or 0x1_0000_0000L).toInt()
fun narrowMul(a: Long, b: Int): Int = (a * b).toInt()
