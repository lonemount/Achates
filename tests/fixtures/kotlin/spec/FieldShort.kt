// achates-fixture
// source: jvm-spec
// feature: FieldShort
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setShort
// method: inc
// method: addTo
// method: negate
// method: copy
// method: isNegative
// method: unsigned
// method: sum
// method: ShortBox#plus(I)I
// method: ShortBox#store(I)V

package spec

// Twin of the Java file: `putfield` and `getfield` of a `short` field (descriptor `S`), sign-extended on a read, the low 16 bits
// on a write. Kotlin has no implicit narrowing, so each write of an Int is `toShort()` (`i2s`) and `b.v++` is `inc()` on a
// Short, which kotlinc writes as an add and an `i2s`.
fun get(b: ShortBox): Short = b.v

fun getInt(b: ShortBox): Int = b.v.toInt()

fun setInt(b: ShortBox, x: Int) {
    b.v = x.toShort()
}

fun setShort(b: ShortBox, x: Short) {
    b.v = x
}

fun inc(b: ShortBox) {
    b.v++
}

fun addTo(b: ShortBox, d: Int) {
    b.v = (b.v + d).toShort()
}

fun negate(b: ShortBox) {
    b.v = (-b.v).toShort()
}

fun copy(dst: ShortBox, src: ShortBox) {
    dst.v = src.v
}

fun isNegative(b: ShortBox): Boolean = b.v < 0

fun unsigned(b: ShortBox): Int = b.v.toInt() and 0xFFFF

fun sum(a: ShortBox, b: ShortBox): Int = a.v + b.v

class ShortBox {
    @JvmField var v: Short = 0

    fun plus(d: Int): Int = this.v + d

    fun store(x: Int) {
        this.v = x.toShort()
    }
}
