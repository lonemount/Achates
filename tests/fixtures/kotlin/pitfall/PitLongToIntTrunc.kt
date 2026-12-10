// achates-fixture
// source: pitfall
// feature: PitLongToIntTrunc
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:truncation@long, pitfall:truncation@int

package pitfall

// Twin of the Java file. Pitfall: `toInt()` of a Long (`l2i`) keeps the low 32 bits: no saturation, no sign extension back.
// 0x1_0000_0000L.toInt() is 0, 0xFFFF_FFFFL.toInt() is -1, 0x8000_0000L.toInt() is MIN.
fun narrow(x: Long): Int = x.toInt()
fun narrowHigh(x: Long): Int = (x ushr 32).toInt()
fun narrowSum(x: Long, y: Long): Int = (x + y).toInt()
fun narrowPlusInt(x: Long, y: Int): Int = x.toInt() + y
fun roundTrip(x: Long): Long = x.toInt().toLong()
fun roundTripMasked(x: Long): Long = x.toInt().toLong() and 0xFFFFFFFFL
fun narrowConst(): Int = 0x1_0000_0000L.toInt()
fun narrowLow32Mask(x: Long): Int = (x and 0xFFFFFFFFL).toInt()
fun narrowMaxPlusOne(): Int = 2147483648L.toInt()
