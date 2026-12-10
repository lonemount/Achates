// achates-fixture
// source: jvm-spec
// feature: LongDivRem
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long

package spec

// Twin of the Java file: ldiv and lrem on Long, including a zero divisor and MIN / -1 (wraps to MIN, no exception; MIN % -1 is 0).
fun div(a: Long, b: Long): Long = a / b
fun rem(a: Long, b: Long): Long = a % b
fun divConst(a: Long): Long = a / 7L
fun remConst(a: Long): Long = a % 7L
fun divMinusOne(a: Long): Long = a / -1L
fun remMinusOne(a: Long): Long = a % -1L
fun divZero(a: Long): Long = a / 0L
fun remZero(a: Long): Long = a % 0L
