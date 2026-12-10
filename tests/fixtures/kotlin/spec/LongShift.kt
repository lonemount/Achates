// achates-fixture
// source: jvm-spec
// feature: LongShift
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: lshl, lshr, lushr on Long with an Int count: only the low six bits of the count are used. The count of a
// Kotlin Long shift is always an Int.
fun shl(a: Long, n: Int): Long = a shl n
fun shr(a: Long, n: Int): Long = a shr n
fun ushr(a: Long, n: Int): Long = a ushr n
fun rotl(a: Long, n: Int): Long = (a shl n) or (a ushr -n)
fun rotr(a: Long, n: Int): Long = (a ushr n) or (a shl -n)
fun shiftOfSum(a: Long, n: Int, m: Int): Long = a shr (n + m)
fun highWord(a: Long): Long = a ushr 32
