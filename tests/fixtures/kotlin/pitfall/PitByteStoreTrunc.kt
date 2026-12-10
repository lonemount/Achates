// achates-fixture
// source: pitfall
// feature: PitByteStoreTrunc
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes

package pitfall

// Twin of the Java file; `300.toByte()` is the cast, and a literal that fits a Byte (`a[i] = 100`) is stored without one.
fun storeInt(a: ByteArray, i: Int, v: Int) {
    a[i] = v.toByte()
}

fun store300(a: ByteArray, i: Int) {
    a[i] = 300.toByte()
}

fun roundTrip300(a: ByteArray, i: Int): Int {
    a[i] = 300.toByte()
    return a[i].toInt()
}

fun storeAndLoad(a: ByteArray, i: Int, v: Int): Int {
    a[i] = v.toByte()
    return a[i].toInt()
}

fun storeHigh(a: ByteArray, i: Int, v: Int) {
    a[i] = (v shr 8).toByte()
}

fun storeLong(a: ByteArray, i: Int, v: Long) {
    a[i] = v.toByte()
}

fun storeLiteral(a: ByteArray, i: Int) {
    a[i] = 100
}

fun storeLiteralNeg(a: ByteArray, i: Int) {
    a[i] = -128
}

fun fillWrap(a: ByteArray, v: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = (v + i * 100).toByte()
        i++
    }
}

fun sumAfterFill(a: ByteArray, v: Int): Int {
    var i = 0
    while (i < a.size) {
        a[i] = (v + i * 100).toByte()
        i++
    }
    var s = 0
    i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}
