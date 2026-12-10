// achates-fixture
// source: jvm-spec
// feature: ConstInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: iconst_m1 .. iconst_5, bipush, sipush and ldc of an int. One function per constant. Kotlin reads a hex
// literal that does not fit an `Int` as a `Long`, so `cHex` writes the value in decimal; `Int.MIN_VALUE` stands for the literal
// that Java writes as -2147483648.
fun cMinus1(): Int = -1
fun cZero(): Int = 0
fun cOne(): Int = 1
fun cTwo(): Int = 2
fun cThree(): Int = 3
fun cFour(): Int = 4
fun cFive(): Int = 5
fun cSix(): Int = 6
fun cMinus2(): Int = -2
fun cMinus128(): Int = -128
fun cPlus127(): Int = 127
fun cPlus128(): Int = 128
fun cMinus129(): Int = -129
fun cPlus32767(): Int = 32767
fun cMinus32768(): Int = -32768
fun cPlus32768(): Int = 32768
fun cMinus32769(): Int = -32769
fun cPlus65536(): Int = 65536
fun cMax(): Int = 2147483647
fun cMin(): Int = Int.MIN_VALUE
fun cHex(): Int = -889275714
fun cFolded(): Int = Int.MAX_VALUE + 1

// A constant used as an operand, not only as the returned value.
fun addBig(x: Int): Int = x + 100000
fun subSmall(x: Int): Int = x - 6
fun mulMinusOne(x: Int): Int = x * -1
fun xorMin(x: Int): Int = x xor Int.MIN_VALUE
