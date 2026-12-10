// achates-fixture
// source: pitfall
// feature: PitCharCompare
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:signed-bytes

package pitfall

// Twin of the Java file. Kotlin compares two Chars with `<` (an int comparison on the widened values), and a Short pair with `<`
// as well (`lessAsShort` goes through `toShort`).
fun isHigh(c: Char): Boolean = c.code > 0x7fff

fun less(a: Char, b: Char): Boolean = a < b

fun lessAsShort(a: Char, b: Char): Boolean = a.code.toShort() < b.code.toShort()

fun equalsMax(c: Char): Boolean = c.code == 0xffff

fun compare(a: Char, b: Char): Int = if (a < b) -1 else if (a == b) 0 else 1

fun inRange(c: Char, lo: Char, hi: Char): Boolean = lo <= c && c <= hi

fun isUpperAscii(c: Char): Boolean = c >= 'A' && c <= 'Z'

fun lessThanNegative(c: Char): Boolean = c.code < -1

fun arrayLess(a: CharArray, i: Int, j: Int): Boolean = a[i] < a[j]

fun maxChar(a: CharArray): Int {
    var m = 0.toChar()
    var i = 0
    while (i < a.size) {
        if (a[i] > m) {
            m = a[i]
        }
        i++
    }
    return m.code
}
