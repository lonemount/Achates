// achates-fixture
// source: tricky-source
// feature: TernaryBoolean
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@boolean

package tricky

// Twin of the Java file: an `if` expression whose arms are booleans (0 or 1 inside the body, D10) and whose result crosses
// the descriptor boundary as Z.
fun pick(f: Boolean, a: Boolean, b: Boolean): Boolean = if (f) a else b
fun lessOrGreater(a: Int, b: Int, f: Boolean): Boolean = if (f) a < b else a > b
fun positiveOrEven(x: Int): Boolean = if (x > 0) true else x % 2 == 0
fun nonZero(x: Long): Boolean = if (x != 0L) true else false
fun negated(f: Boolean): Boolean = if (f) false else true
fun asInt(f: Boolean): Int = if (f) 1 else 0
fun viaLocal(a: Int, b: Int): Int {
    val r = if (a > b) a - b > 5 else b - a > 5
    return if (r) 100 else 200
}
