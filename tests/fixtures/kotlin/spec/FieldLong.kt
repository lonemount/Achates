// achates-fixture
// source: jvm-spec
// feature: FieldLong
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: setGet
// method: fromInt
// method: inc
// method: addTo
// method: scale
// method: high
// method: shiftIn
// method: copy
// method: LongBox#twice()J
// method: LongBox#reset()V

package spec

// Twin of the Java file: `putfield` and `getfield` of a `long` field, a value of two words. `fromInt` widens (`i2l`), `high`
// narrows (`l2i`), `scale` multiplies a long field by an Int, `shiftIn` runs shifts and a bit-or on the field in place.
fun get(b: LongBox): Long = b.v

fun set(b: LongBox, v: Long) {
    b.v = v
}

fun setGet(b: LongBox, v: Long): Long {
    b.v = v
    return b.v
}

fun fromInt(b: LongBox, x: Int) {
    b.v = x.toLong()
}

fun inc(b: LongBox) {
    b.v++
}

fun addTo(b: LongBox, d: Long) {
    b.v += d
}

fun scale(b: LongBox, k: Int) {
    b.v *= k
}

fun high(b: LongBox): Int = (b.v ushr 32).toInt()

fun shiftIn(b: LongBox, s: Int, x: Long) {
    b.v = (b.v shl s) or x
    b.v = b.v xor (b.v shr 7)
}

fun copy(dst: LongBox, src: LongBox) {
    dst.v = src.v
}

class LongBox {
    @JvmField var v: Long = 0L

    fun twice(): Long = this.v * 2

    fun reset() {
        this.v = 0L
    }
}
