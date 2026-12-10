// achates-fixture
// source: jvm-spec
// feature: FieldByte
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setByte
// method: inc
// method: addTo
// method: negate
// method: copy
// method: isNegative
// method: unsigned
// method: sum
// method: ByteBox#plus(I)I
// method: ByteBox#store(I)V

package spec

// Twin of the Java file: `putfield` and `getfield` of a `byte` field (descriptor `B`), sign-extended on a read, the low 8 bits
// on a write. Kotlin has no implicit narrowing, so each write of an Int is `toByte()` (`i2b`) and `b.v++` is `inc()` on a
// Byte, which kotlinc writes as an add and an `i2b`.
fun get(b: ByteBox): Byte = b.v

fun getInt(b: ByteBox): Int = b.v.toInt()

fun setInt(b: ByteBox, x: Int) {
    b.v = x.toByte()
}

fun setByte(b: ByteBox, x: Byte) {
    b.v = x
}

fun inc(b: ByteBox) {
    b.v++
}

fun addTo(b: ByteBox, d: Int) {
    b.v = (b.v + d).toByte()
}

fun negate(b: ByteBox) {
    b.v = (-b.v).toByte()
}

fun copy(dst: ByteBox, src: ByteBox) {
    dst.v = src.v
}

fun isNegative(b: ByteBox): Boolean = b.v < 0

fun unsigned(b: ByteBox): Int = b.v.toInt() and 0xFF

fun sum(a: ByteBox, b: ByteBox): Int = a.v + b.v

class ByteBox {
    @JvmField var v: Byte = 0

    fun plus(d: Int): Int = this.v + d

    fun store(x: Int) {
        this.v = x.toByte()
    }
}
