// achates-fixture
// source: pitfall
// feature: PitShiftLongCount
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, pitfall:shift-masking@long

package pitfall

// Twin of the Java file. Kotlin has no shift of an Int by a Long count: the count must be an Int, so `n.toInt()` (l2i) is written
// out. That is the step Java takes by itself: the count is narrowed, then `ishl` masks it to 5 bits, so a count of 2^32 + 1 acts
// as 1. `long << int` is `lshl` (masked to 6 bits); the Long-count functions narrow first.
fun intShlLong(x: Int, n: Long): Int = x shl n.toInt()
fun intShrLong(x: Int, n: Long): Int = x shr n.toInt()
fun intUshrLong(x: Int, n: Long): Int = x ushr n.toInt()
fun longShlInt(x: Long, n: Int): Long = x shl n
fun longShlLong(x: Long, n: Long): Long = x shl n.toInt()
fun longShrLong(x: Long, n: Long): Long = x shr n.toInt()
fun longUshrLong(x: Long, n: Long): Long = x ushr n.toInt()
fun intShlHighBit(x: Int, n: Long): Int = x shl (n or 4294967296L).toInt()
fun longShlHighBit(x: Long, n: Long): Long = x shl (n or 4294967296L).toInt()
fun intShlSignBit(x: Int, n: Long): Int = x shl (n xor Long.MIN_VALUE).toInt()
