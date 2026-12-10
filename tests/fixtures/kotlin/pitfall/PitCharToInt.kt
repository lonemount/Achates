// achates-fixture
// source: pitfall
// feature: PitCharToInt
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package pitfall

// Twin of the Java file. `c.code` is the int the JVM holds for a Char; `x.toChar()` is the i2c.
fun widen(c: Char): Int = c.code

fun widenLong(c: Char): Long = c.code.toLong()

fun viaI2C(x: Int): Int {
    val c = x.toChar()
    return c.code
}

fun assignToInt(c: Char): Int {
    val i = c.code
    return i
}

fun maxOf(a: Char, b: Char): Int = if (a > b) a.code else b.code

fun ternaryZero(flag: Int, c: Char): Int = if (flag != 0) c.code else 0

fun highConst(): Int {
    val c = '\uffff'
    return c.code
}

fun lowConst(): Int {
    val c = '\u0000'
    return c.code
}

fun sumWidened(a: CharArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i].code
        i++
    }
    return s
}

fun fillAndSum(a: CharArray, v: Int): Int {
    var i = 0
    while (i < a.size) {
        a[i] = (v + i).toChar()
        i++
    }
    var s = 0
    i = 0
    while (i < a.size) {
        s += a[i].code
        i++
    }
    return s
}
