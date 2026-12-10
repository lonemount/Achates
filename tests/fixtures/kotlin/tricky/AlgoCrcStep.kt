// achates-fixture
// source: tricky-source
// feature: AlgoCrcStep
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:checksum-loop, pitfall:signed-bytes, pitfall:shift-mask@int, pitfall:shift-mask@long, tricky:narrow-compound

package tricky

// Twin of the Java file. `0xEDB88320` does not fit an Int in Kotlin, so the polynomial is written `0xEDB88320.toInt()` (a constant
// the compiler folds to the same int) and the 64-bit one `-0x3693A86A2878F0BEL`. `ushr` is the unsigned shift and `-x` is
// `ineg`/`lneg`. The Byte state of `crc8` is narrowed with `toByte()`.
fun crc32(d: ByteArray): Int {
    var crc = 0.inv()
    var i = 0
    while (i < d.size) {
        crc = crc xor (d[i].toInt() and 0xff)
        var k = 0
        while (k < 8) {
            crc = (crc ushr 1) xor (0xEDB88320.toInt() and -(crc and 1))
            k++
        }
        i++
    }
    return crc.inv()
}

fun crc32Branch(d: ByteArray): Int {
    var crc = -1
    var i = 0
    while (i < d.size) {
        crc = crc xor (d[i].toInt() and 0xff)
        var k = 0
        while (k < 8) {
            if ((crc and 1) != 0) {
                crc = (crc ushr 1) xor 0xEDB88320.toInt()
            } else {
                crc = crc ushr 1
            }
            k++
        }
        i++
    }
    return crc.inv()
}

fun crc32Signed(d: ByteArray): Int {
    var crc = 0.inv()
    var i = 0
    while (i < d.size) {
        crc = crc xor d[i].toInt()
        var k = 0
        while (k < 8) {
            crc = (crc ushr 1) xor (0xEDB88320.toInt() and -(crc and 1))
            k++
        }
        i++
    }
    return crc.inv()
}

fun crc32Step(state: Int, x: Byte): Int {
    var crc = state xor (x.toInt() and 0xff)
    var k = 0
    while (k < 8) {
        crc = (crc ushr 1) xor (0xEDB88320.toInt() and -(crc and 1))
        k++
    }
    return crc
}

fun crc16(d: ByteArray): Int {
    var crc = 0xFFFF
    var i = 0
    while (i < d.size) {
        crc = crc xor ((d[i].toInt() and 0xff) shl 8)
        var k = 0
        while (k < 8) {
            if ((crc and 0x8000) != 0) {
                crc = ((crc shl 1) xor 0x1021) and 0xFFFF
            } else {
                crc = (crc shl 1) and 0xFFFF
            }
            k++
        }
        i++
    }
    return crc
}

fun crc8(d: ByteArray): Byte {
    var crc: Byte = 0
    var i = 0
    while (i < d.size) {
        crc = (crc.toInt() xor d[i].toInt()).toByte()
        var k = 0
        while (k < 8) {
            if ((crc.toInt() and 0x80) != 0) {
                crc = ((crc.toInt() shl 1) xor 0x07).toByte()
            } else {
                crc = (crc.toInt() shl 1).toByte()
            }
            k++
        }
        i++
    }
    return crc
}

fun crc64(d: ByteArray): Long {
    var crc = 0L.inv()
    var i = 0
    while (i < d.size) {
        crc = crc xor (d[i].toLong() and 0xffL)
        var k = 0
        while (k < 8) {
            crc = (crc ushr 1) xor (-0x3693A86A2878F0BEL and -(crc and 1L))
            k++
        }
        i++
    }
    return crc.inv()
}
