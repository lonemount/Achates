// achates-fixture
// source: pitfall
// feature: PitCharArith
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width

package pitfall

// Twin of the Java file. Kotlin gives `Char + Int` and `Char - Char` their own types (a Char, an Int); `digit` and `digitValue`
// use them (iadd and i2c, isub), and the other methods go through `code`.
fun plusOneInt(c: Char): Int = c.code + 1

fun plusOneChar(c: Char): Char = (c.code + 1).toChar()

fun minusOneInt(c: Char): Int = c.code - 1

fun minusOneChar(c: Char): Char = (c.code - 1).toChar()

fun diff(a: Char, b: Char): Int = a.code - b.code

fun product(a: Char, b: Char): Int = a.code * b.code

fun sumChars(a: Char, b: Char): Char = (a.code + b.code).toChar()

fun average(a: Char, b: Char): Int = (a.code + b.code) / 2

fun digit(d: Int): Char = '0' + d

fun digitValue(c: Char): Int = c - '0'

fun toUpper(c: Char): Char = if (c >= 'a' && c <= 'z') (c.code - 32).toChar() else c

fun hash(a: CharArray): Int {
    var h = 7
    var i = 0
    while (i < a.size) {
        h = h * 31 + a[i].code
        i++
    }
    return h
}
