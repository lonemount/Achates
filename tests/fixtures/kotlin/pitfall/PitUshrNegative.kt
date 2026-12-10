// achates-fixture
// source: pitfall
// feature: PitUshrNegative
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:shift-masking@int, pitfall:shift-masking@long

package pitfall

// Twin of the Java file. Pitfall: `ushr` fills with zeros, `shr` with the sign bit. On a negative value they differ
// (-1 ushr 1 == MAX, -1 shr 1 == -1); `ushr 0` leaves a negative value unchanged. Rust has no `>>>`: it is a cast to unsigned.
fun ushr(x: Int, n: Int): Int = x ushr n
fun shr(x: Int, n: Int): Int = x shr n
fun ushrOne(x: Int): Int = x ushr 1
fun shrOne(x: Int): Int = x shr 1
fun ushrZero(x: Int): Int = x ushr 0
fun ushr31(x: Int): Int = x ushr 31
fun shr31(x: Int): Int = x shr 31
fun ushrMinusOneBy(n: Int): Int = -1 ushr n
fun shrMinusOneBy(n: Int): Int = -1 shr n
fun lushr(x: Long, n: Int): Long = x ushr n
fun lshr(x: Long, n: Int): Long = x shr n
fun lushrOne(x: Long): Long = x ushr 1
fun lshrOne(x: Long): Long = x shr 1
fun lushrZero(x: Long): Long = x ushr 0
fun lushr63(x: Long): Long = x ushr 63
fun lshr63(x: Long): Long = x shr 63
fun lushrMinusOneBy(n: Int): Long = -1L ushr n
fun lshrMinusOneBy(n: Int): Long = -1L shr n
