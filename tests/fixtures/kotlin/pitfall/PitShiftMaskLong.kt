// achates-fixture
// source: pitfall
// feature: PitShiftMaskLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@long, corner:shift-count-over-width@long

package pitfall

// Twin of the Java file. Pitfall and corner (JVMS 6.5 lshl, lshr, lushr): only the low 6 bits of the count are used.
// `x shl 64 == x`, `x shl 65 == x shl 1`, `x shl -1 == x shl 63`. The count of a Long shift is an Int.
fun shl(x: Long, n: Int): Long = x shl n
fun shr(x: Long, n: Int): Long = x shr n
fun ushr(x: Long, n: Int): Long = x ushr n
fun shl32(x: Long): Long = x shl 32
fun shl64(x: Long): Long = x shl 64
fun shl65(x: Long): Long = x shl 65
fun shlNeg1(x: Long): Long = x shl -1
fun shr64(x: Long): Long = x shr 64
fun shr65(x: Long): Long = x shr 65
fun ushr64(x: Long): Long = x ushr 64
fun ushr65(x: Long): Long = x ushr 65
fun ushrNeg1(x: Long): Long = x ushr -1
fun shl63(x: Long): Long = x shl 63
fun oneShlBy(n: Int): Long = 1L shl n
