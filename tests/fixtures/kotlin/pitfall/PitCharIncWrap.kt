// achates-fixture
// source: pitfall
// feature: PitCharIncWrap
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, tricky:narrow-compound
// method: inc
// method: dec
// method: incAsInt
// method: postIncValue
// method: preIncValue
// method: incMax
// method: decZero
// method: loopWrap
// bound: n in 0..40
// method: loopDown
// bound: n in 0..40

package pitfall

// Twin of the Java file; `x++` on a Char local is `inc` (iadd, i2c).
fun inc(c: Char): Char {
    var x = c
    x++
    return x
}

fun dec(c: Char): Char {
    var x = c
    x--
    return x
}

fun incAsInt(c: Char): Int {
    var x = c
    x++
    return x.code
}

fun postIncValue(c: Char): Char {
    var x = c
    return x++
}

fun preIncValue(c: Char): Char {
    var x = c
    return ++x
}

fun loopWrap(start: Char, n: Int): Int {
    var c = start
    var i = 0
    while (i < n) {
        c++
        i++
    }
    return c.code
}

fun loopDown(start: Char, n: Int): Int {
    var c = start
    var i = 0
    while (i < n) {
        c--
        i++
    }
    return c.code
}

fun incMax(): Char {
    var c = '\uffff'
    c++
    return c
}

fun decZero(): Char {
    var c = 0.toChar()
    c--
    return c
}
