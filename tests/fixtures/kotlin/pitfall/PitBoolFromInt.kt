// achates-fixture
// source: pitfall
// feature: PitBoolFromInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bool-from-int

package pitfall

// Twin of the Java file. Kotlin has no implicit int-to-boolean either; `x != 0` and `(x and 1) == 1` are different tests:
// `nonZero` is true for 2 and `lowBit` is not, `oddByRem` (`x % 2 == 1`) is false for every negative odd `x`, `truncated` tests the
// low 32 bits of a `Long` and `wide` the whole value.
fun nonZero(x: Int): Boolean = x != 0
fun lowBit(x: Int): Boolean = (x and 1) == 1
fun lowBitNe(x: Int): Boolean = (x and 1) != 0
fun oddByRem(x: Int): Boolean = x % 2 == 1
fun oddAbs(x: Int): Boolean = x % 2 != 0
fun truncated(x: Long): Boolean = x.toInt() != 0
fun wide(x: Long): Boolean = x != 0L
fun anyShared(a: Int, b: Int): Boolean = (a and b) != 0
fun asInt(x: Int): Int = if (nonZero(x)) 1 else 0
fun flagSum(x: Int): Int {
    var s = 0
    if ((x and 1) == 1) s += 1
    if ((x and 2) != 0) s += 2
    if (x < 0) s += 4
    return s
}
