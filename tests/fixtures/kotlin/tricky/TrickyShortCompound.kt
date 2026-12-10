// achates-fixture
// source: tricky-source
// feature: TrickyShortCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:narrow-cast

package tricky

// Twin of the Java file: no compound assignment on a Short in Kotlin, so each method writes `(s op x).toShort()` (an i2s after
// the int operation); `x++` and `++x` on a Short local narrow with an i2s.
fun addOne(s: Short): Short = (s + 1).toShort()

fun addInt(s: Short, x: Int): Short = (s + x).toShort()

fun addLong(s: Short, x: Long): Short = (s + x).toShort()

fun subOne(s: Short): Short = (s - 1).toShort()

fun mulTwo(s: Short): Short = (s * 2).toShort()

fun mulInt(s: Short, k: Int): Short = (s * k).toShort()

fun shl1(s: Short): Short = (s.toInt() shl 1).toShort()

fun shr1(s: Short): Short = (s.toInt() shr 1).toShort()

fun ushr1(s: Short): Short = (s.toInt() ushr 1).toShort()

fun xorMask(s: Short, m: Int): Short = (s.toInt() xor m).toShort()

fun incr(s: Short): Short {
    var x = s
    x++
    return x
}

fun decr(s: Short): Short {
    var x = s
    x--
    return x
}

fun postIncValue(s: Short): Short {
    var x = s
    return x++
}

fun preIncValue(s: Short): Short {
    var x = s
    return ++x
}

fun sumShorts(a: ShortArray): Short {
    var t: Short = 0
    var i = 0
    while (i < a.size) {
        t = (t + a[i]).toShort()
        i++
    }
    return t
}

fun scaleAll(a: ShortArray, k: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = (a[i] * k).toShort()
        i++
    }
}
