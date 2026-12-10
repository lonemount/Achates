// achates-fixture
// source: tricky-source
// feature: TrickyByteCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:narrow-cast, pitfall:signed-bytes

package tricky

// Twin of the Java file. Kotlin has no `b += 1` on a Byte (the sum is an Int), so each method writes the narrowing as
// `(b + 1).toByte()`: iadd, i2b. `x++` and `++x` on a Byte local are the compound forms Kotlin keeps; kotlinc narrows them
// with an i2b too.
fun addOne(b: Byte): Byte = (b + 1).toByte()

fun addInt(b: Byte, x: Int): Byte = (b + x).toByte()

fun addLong(b: Byte, x: Long): Byte = (b + x).toByte()

fun subOne(b: Byte): Byte = (b - 1).toByte()

fun mulTwo(b: Byte): Byte = (b * 2).toByte()

fun shl1(b: Byte): Byte = (b.toInt() shl 1).toByte()

fun shr1(b: Byte): Byte = (b.toInt() shr 1).toByte()

fun ushr1(b: Byte): Byte = (b.toInt() ushr 1).toByte()

fun ushrN(b: Byte, n: Int): Byte = (b.toInt() ushr n).toByte()

fun xorMask(b: Byte, m: Int): Byte = (b.toInt() xor m).toByte()

fun incr(b: Byte): Byte {
    var x = b
    x++
    return x
}

fun decr(b: Byte): Byte {
    var x = b
    x--
    return x
}

fun postIncValue(b: Byte): Byte {
    var x = b
    return x++
}

fun preIncValue(b: Byte): Byte {
    var x = b
    return ++x
}

fun sumBytes(a: ByteArray): Byte {
    var s: Byte = 0
    var i = 0
    while (i < a.size) {
        s = (s + a[i]).toByte()
        i++
    }
    return s
}

fun addAll(a: ByteArray, x: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = (a[i] + x).toByte()
        i++
    }
}
