// achates-fixture
// source: tricky-source
// feature: AlgoAdler
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:checksum-loop, pitfall:signed-bytes, pitfall:rem-sign@int

package tricky

// Twin of the Java file. `b.toInt() and 0xff` is the unsigned byte, and `a + d[i]` (an Int and a Byte) sign-extends. Kotlin's
// `%` is `irem` with the dividend's sign, as in Java.
fun adler32(d: ByteArray): Int {
    var a = 1
    var b = 0
    var i = 0
    while (i < d.size) {
        a = (a + (d[i].toInt() and 0xff)) % 65521
        b = (b + a) % 65521
        i++
    }
    return (b shl 16) or a
}

fun adler32Signed(d: ByteArray): Int {
    var a = 1
    var b = 0
    var i = 0
    while (i < d.size) {
        a = (a + d[i]) % 65521
        b = (b + a) % 65521
        i++
    }
    return (b shl 16) or a
}

fun adler32Range(d: ByteArray, off: Int, len: Int): Int {
    var a = 1
    var b = 0
    var i = off
    while (i < off + len) {
        a = (a + (d[i].toInt() and 0xff)) % 65521
        b = (b + a) % 65521
        i++
    }
    return (b shl 16) or a
}

fun fletcher16(d: ByteArray): Int {
    var s1 = 0
    var s2 = 0
    for (x in d) {
        s1 = (s1 + (x.toInt() and 0xff)) % 255
        s2 = (s2 + s1) % 255
    }
    return (s2 shl 8) or s1
}

fun adlerLong(d: ByteArray): Long {
    var a = 1L
    var b = 0L
    var i = 0
    while (i < d.size) {
        a = (a + (d[i].toLong() and 0xffL)) % 65521L
        b = (b + a) % 65521L
        i++
    }
    return (b shl 16) or a
}

fun adlerStep(state: Int, x: Byte): Int {
    var a = state and 0xffff
    var b = state ushr 16
    a = (a + (x.toInt() and 0xff)) % 65521
    b = (b + a) % 65521
    return (b shl 16) or a
}
