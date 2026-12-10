// achates-fixture
// source: tricky-source
// feature: AlgoChecksumLen
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-checksum-len, tricky:checksum-loop, pitfall:remainder-sign@int, pitfall:remainder-sign@long, rule:params-borrowed

package tricky

// Twin of the Java file (M8-F1). The polynomials are written as the signed values of 0xEDB88320 and 0xC96C5795D7870F42.
fun adlerInts(a: IntArray): Int {
    var s1 = 1
    var s2 = 0
    var i = 0
    while (i < a.size) {
        s1 = (s1 + (a[i] and 0xff)) % 65521
        s2 = (s2 + s1) % 65521
        i++
    }
    return (s2 shl 16) or s1
}

fun adlerSigned(a: IntArray): Int {
    var s1 = 1
    var s2 = 0
    var i = 0
    while (i < a.size) {
        s1 = (s1 + a[i]) % 65521
        s2 = (s2 + s1) % 65521
        i++
    }
    return (s2 shl 16) or s1
}

fun fletcherLongs(a: LongArray): Int {
    var s1 = 0
    var s2 = 0
    var i = 0
    while (i < a.size) {
        s1 = (s1 + (a[i] and 0xffL).toInt()) % 255
        s2 = (s2 + s1) % 255
        i++
    }
    return (s2 shl 8) or s1
}

fun crcStep(crc0: Int, b: Int): Int {
    var crc = crc0 xor (b and 0xff)
    var k = 0
    while (k < 8) {
        crc = (crc ushr 1) xor (-306674912 and -(crc and 1))
        k++
    }
    return crc
}

fun crc32(a: IntArray): Int {
    var crc = -1
    var i = 0
    while (i < a.size) {
        crc = crcStep(crc, a[i])
        i++
    }
    return crc.inv()
}

fun crcStepLong(crc0: Long, b: Long): Long {
    var crc = crc0 xor (b and 0xffL)
    var k = 0
    while (k < 8) {
        crc = (crc ushr 1) xor (-3932672073523589310L and -(crc and 1L))
        k++
    }
    return crc
}

fun crc64(a: LongArray): Long {
    var crc = -1L
    var i = 0
    while (i < a.size) {
        crc = crcStepLong(crc, a[i])
        i++
    }
    return crc.inv()
}

fun rollHash(a: IntArray): Int {
    var h = 0
    var i = 0
    while (i < a.size) {
        h = ((h shl 5) or (h ushr 27)) xor a[i]
        i++
    }
    return h
}
