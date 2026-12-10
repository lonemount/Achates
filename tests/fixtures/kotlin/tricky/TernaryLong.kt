// achates-fixture
// source: tricky-source
// feature: TernaryLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@long

package tricky

// Twin of the Java file: the arms are two-word values on the operand stack across the join, and the condition is an lcmp or
// an int test.
fun max(a: Long, b: Long): Long = if (a > b) a else b
fun min(a: Long, b: Long): Long = if (a < b) a else b
fun abs(a: Long): Long = if (a < 0) -a else a          // abs(MIN) is MIN
fun pick(f: Boolean, a: Long, b: Long): Long = if (f) a else b
fun selectEq(a: Long, b: Long, x: Long, y: Long): Long = if (a == b) x else y
fun orOne(a: Long): Long = if (a != 0L) a else 1L
fun intCondition(c: Int, a: Long, b: Long): Long = if (c > 0) a + b else a - b
fun asOperand(a: Long, b: Long): Long = (if (a <= b) b - a else a - b) * 5L
fun constArms(a: Long): Long = if (a >= 0) 4294967296L else -4294967296L
