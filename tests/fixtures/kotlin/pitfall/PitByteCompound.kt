// achates-fixture
// source: pitfall
// feature: PitByteCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:narrow-cast, tricky:narrow-compound
// method: plusOneAssign
// method: plusOneCast
// method: times2
// method: incPost
// method: incInto
// method: at127
// method: atMinus128
// method: loopWrap
// bound: n in 0..300
// method: loopInc
// bound: n in 0..300

package pitfall

// Twin of the Java file. Kotlin's `b++` on a Byte local keeps the type (iadd, i2b) and `(b + 1).toByte()` is the written-out form.
fun plusOneAssign(b: Byte): Byte = (b + 1).toByte()

fun plusOneCast(b: Byte): Byte {
    val r = (b + 1).toByte()
    return r
}

fun times2(b: Byte): Byte = (b * 2).toByte()

fun incPost(b: Byte): Byte {
    var x = b
    x++
    return x
}

fun incInto(b: Byte): Int {
    var x = b
    x++
    return x.toInt()
}

fun at127(): Int {
    var b: Byte = 127
    b++
    return b.toInt()
}

fun atMinus128(): Int {
    var b: Byte = -128
    b--
    return b.toInt()
}

fun loopWrap(n: Int, step: Int): Int {
    var b: Byte = 0
    var i = 0
    while (i < n) {
        b = (b + step).toByte()
        i++
    }
    return b.toInt()
}

fun loopInc(n: Int): Int {
    var b: Byte = 0
    var i = 0
    while (i < n) {
        b++
        i++
    }
    return b.toInt()
}
