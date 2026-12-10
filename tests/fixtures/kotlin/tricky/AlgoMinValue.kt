// achates-fixture
// source: tricky-source
// feature: AlgoMinValue
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-min-value, corner:min-div-minus-one@int, corner:min-div-minus-one@long, corner:divide-by-zero@int, corner:divide-by-zero@long, corner:shift-count-over-width@int, corner:shift-count-over-width@long, pitfall:remainder-sign@int, pitfall:remainder-sign@long, pitfall:shift-masking@int, pitfall:shift-masking@long, pitfall:overflow@int, pitfall:overflow@long

package tricky

// Twin of the Java file (M8-F1), without `shlByLong`: Kotlin's `shl` takes an `Int` count. `Math.abs` is `java.lang.Math.abs`, a
// row of the JDK table, as in `JdkMathAbs.kt`.
fun negInt(x: Int): Int = -x

fun negLong(x: Long): Long = -x

fun absInt(x: Int): Int = Math.abs(x)

fun absLong(x: Long): Long = Math.abs(x)

fun absManual(x: Int): Int = if (x < 0) -x else x

fun absIsNegative(x: Int): Int = if (Math.abs(x) < 0) 1 else 0

fun absIsNegativeLong(x: Long): Int = if (Math.abs(x) < 0) 1 else 0

fun negNegSame(x: Int): Int = if (-(-x) == x) 1 else 0

fun divMinusOne(x: Int): Int = x / -1

fun divMinusOneLong(x: Long): Long = x / -1L

fun div(x: Int, y: Int): Int = x / y

fun rem(x: Int, y: Int): Int = x % y

fun divLong(x: Long, y: Long): Long = x / y

fun remLong(x: Long, y: Long): Long = x % y

fun divRemCheck(x: Int, y: Int): Int = (x / y) * y + x % y

fun shl(x: Int, n: Int): Int = x shl n

fun shr(x: Int, n: Int): Int = x shr n

fun ushr(x: Int, n: Int): Int = x ushr n

fun shlLong(x: Long, n: Int): Long = x shl n

fun shrLong(x: Long, n: Int): Long = x shr n

fun ushrLong(x: Long, n: Int): Long = x ushr n

fun shlWide(x: Int): Int = x shl 32

fun ushrWide(x: Long): Long = x ushr 64
