// achates-fixture
// source: jvm-spec
// feature: ArrByte
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:byte-array-load, pitfall:signed-bytes
// method: fresh
// bound: n in -3..40
// method: load
// method: loadUnsigned
// method: store
// method: storeConst
// method: roundTrip
// method: addTo
// method: sum
// method: sumUnsigned
// method: packSigned
// method: packUnsigned

package spec

// Twin of the Java file: ByteArray is newarray byte; a[i] reads with baload (sign-extended), and `toByte()` is the i2b in
// front of bastore. `packSigned` forgets the mask, as in the Java file.
fun fresh(n: Int, v: Int): ByteArray {
    val a = ByteArray(n)
    var i = 0
    while (i < n) {
        a[i] = (v + i).toByte()
        i++
    }
    return a
}

fun load(a: ByteArray, i: Int): Int = a[i].toInt()

fun loadUnsigned(a: ByteArray, i: Int): Int = a[i].toInt() and 0xFF

fun store(a: ByteArray, i: Int, v: Int) {
    a[i] = v.toByte()
}

fun storeConst(a: ByteArray, i: Int) {
    a[i] = 200.toByte()
}

fun roundTrip(a: ByteArray, i: Int, v: Int): Int {
    a[i] = v.toByte()
    return a[i].toInt()
}

fun addTo(a: ByteArray, i: Int, x: Int) {
    a[i] = (a[i] + x).toByte()
}

fun sum(a: ByteArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumUnsigned(a: ByteArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i].toInt() and 0xFF
        i++
    }
    return s
}

fun packSigned(a: ByteArray): Int = (a[0].toInt() shl 24) or (a[1].toInt() shl 16) or (a[2].toInt() shl 8) or a[3].toInt()

fun packUnsigned(a: ByteArray): Int =
    ((a[0].toInt() and 0xFF) shl 24) or ((a[1].toInt() and 0xFF) shl 16) or ((a[2].toInt() and 0xFF) shl 8) or (a[3].toInt() and 0xFF)
