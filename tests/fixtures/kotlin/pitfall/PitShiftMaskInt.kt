// achates-fixture
// source: pitfall
// feature: PitShiftMaskInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, corner:shift-count-over-width@int

package pitfall

// Twin of the Java file. Pitfall and corner (JVMS 6.5 ishl, ishr, iushr): only the low 5 bits of the count are used.
// `x shl 32 == x`, `x shl 33 == x shl 1`, `x shl -1 == x shl 31`. The Rust `<<` panics (debug) on a count >= 32.
fun shl(x: Int, n: Int): Int = x shl n
fun shr(x: Int, n: Int): Int = x shr n
fun ushr(x: Int, n: Int): Int = x ushr n
fun shl32(x: Int): Int = x shl 32
fun shl33(x: Int): Int = x shl 33
fun shlNeg1(x: Int): Int = x shl -1
fun shr32(x: Int): Int = x shr 32
fun shr33(x: Int): Int = x shr 33
fun ushr32(x: Int): Int = x ushr 32
fun ushr33(x: Int): Int = x ushr 33
fun ushrNeg1(x: Int): Int = x ushr -1
fun shl31(x: Int): Int = x shl 31
fun oneShlBy(n: Int): Int = 1 shl n
