// achates-fixture
// source: tricky-source
// feature: TrickyCharCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:char-width

package tricky

// Twin of the Java file. Kotlin has `Char + Int` and `Char - Int` (both give a Char: iadd or isub, then i2c); there is no
// `Char * Int`, so `mulTwo` goes through `code`. `x++` on a Char local is a compound form that narrows with an i2c.
fun addOne(c: Char): Char = c + 1

fun addInt(c: Char, x: Int): Char = c + x

fun addLong(c: Char, x: Long): Char = (c.code + x).toInt().toChar()

fun subOne(c: Char): Char = c - 1

fun mulTwo(c: Char): Char = (c.code * 2).toChar()

fun shl1(c: Char): Char = (c.code shl 1).toChar()

fun shr1(c: Char): Char = (c.code shr 1).toChar()

fun xorMask(c: Char, m: Int): Char = (c.code xor m).toChar()

fun incr(c: Char): Char {
    var x = c
    x++
    return x
}

fun decr(c: Char): Char {
    var x = c
    x--
    return x
}

fun postIncValue(c: Char): Char {
    var x = c
    return x++
}

fun preIncValue(c: Char): Char {
    var x = c
    return ++x
}

fun sumChars(a: CharArray): Char {
    var t = 0.toChar()
    var i = 0
    while (i < a.size) {
        t = (t.code + a[i].code).toChar()
        i++
    }
    return t
}

fun shiftUpAll(a: CharArray, d: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = a[i] + d
        i++
    }
}

fun incAsInt(c: Char): Int {
    var x = c
    x++
    return x.code
}
