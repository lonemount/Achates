// achates-fixture
// source: jvm-spec
// feature: ShiftConstCount
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:shift-count-over-width@int, corner:shift-count-over-width@long

package spec

// Twin of the Java file: shifts by constant counts 0, 1, 31, 32, 33, 63, 64 and -1, for Int (ishl ishr iushr) and Long (lshl lshr
// lushr). Names are <i|l><shl|shr|ushr><count>. The count is not reduced by the source, so a count of 32 on an Int reaches the
// machine as 32.

fun ishl0(x: Int): Int = x shl 0
fun ishl1(x: Int): Int = x shl 1
fun ishl31(x: Int): Int = x shl 31
fun ishl32(x: Int): Int = x shl 32
fun ishl33(x: Int): Int = x shl 33
fun ishl63(x: Int): Int = x shl 63
fun ishl64(x: Int): Int = x shl 64
fun ishlMinus1(x: Int): Int = x shl -1

fun ishr0(x: Int): Int = x shr 0
fun ishr1(x: Int): Int = x shr 1
fun ishr31(x: Int): Int = x shr 31
fun ishr32(x: Int): Int = x shr 32
fun ishr33(x: Int): Int = x shr 33
fun ishr63(x: Int): Int = x shr 63
fun ishr64(x: Int): Int = x shr 64
fun ishrMinus1(x: Int): Int = x shr -1

fun iushr0(x: Int): Int = x ushr 0
fun iushr1(x: Int): Int = x ushr 1
fun iushr31(x: Int): Int = x ushr 31
fun iushr32(x: Int): Int = x ushr 32
fun iushr33(x: Int): Int = x ushr 33
fun iushr63(x: Int): Int = x ushr 63
fun iushr64(x: Int): Int = x ushr 64
fun iushrMinus1(x: Int): Int = x ushr -1

fun lshl0(x: Long): Long = x shl 0
fun lshl1(x: Long): Long = x shl 1
fun lshl31(x: Long): Long = x shl 31
fun lshl32(x: Long): Long = x shl 32
fun lshl33(x: Long): Long = x shl 33
fun lshl63(x: Long): Long = x shl 63
fun lshl64(x: Long): Long = x shl 64
fun lshlMinus1(x: Long): Long = x shl -1

fun lshr0(x: Long): Long = x shr 0
fun lshr1(x: Long): Long = x shr 1
fun lshr31(x: Long): Long = x shr 31
fun lshr32(x: Long): Long = x shr 32
fun lshr33(x: Long): Long = x shr 33
fun lshr63(x: Long): Long = x shr 63
fun lshr64(x: Long): Long = x shr 64
fun lshrMinus1(x: Long): Long = x shr -1

fun lushr0(x: Long): Long = x ushr 0
fun lushr1(x: Long): Long = x ushr 1
fun lushr31(x: Long): Long = x ushr 31
fun lushr32(x: Long): Long = x ushr 32
fun lushr33(x: Long): Long = x ushr 33
fun lushr63(x: Long): Long = x ushr 63
fun lushr64(x: Long): Long = x ushr 64
fun lushrMinus1(x: Long): Long = x ushr -1
