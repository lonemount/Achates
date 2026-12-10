// achates-fixture
// source: pitfall
// feature: PitRemSignLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:remainder-sign@long

package pitfall

// Twin of the Java file. Pitfall: Long `%` takes the sign of the dividend.
fun rem(a: Long, b: Long): Long = a % b
fun remByThree(a: Long): Long = a % 3L
fun remByNegThree(a: Long): Long = a % -3L
fun remSevenBy(b: Long): Long = 7L % b
fun remNegSevenBy(b: Long): Long = -7L % b
fun floorMod(a: Long, b: Long): Long = ((a % b) + b) % b
fun divRemIdentity(a: Long, b: Long): Long = (a / b) * b + (a % b)
