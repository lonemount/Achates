// achates-fixture
// source: jvm-spec
// feature: FieldInt
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: setGet
// method: inc
// method: addTo
// method: copy
// method: sum
// method: swap
// method: wrap
// method: IntBox#twice()I
// method: IntBox#reset()V
// method: IntBox#addGet(I)I

package spec

// Twin of the Java file: `putfield` and `getfield` of an `int` field, through a parameter and through `this`. `@JvmField` makes
// the field public and removes the accessors, so the access is the instruction itself and not a call of a getter.
fun get(b: IntBox): Int = b.v

fun set(b: IntBox, v: Int) {
    b.v = v
}

fun setGet(b: IntBox, v: Int): Int {
    b.v = v
    return b.v
}

fun inc(b: IntBox) {
    b.v++
}

fun addTo(b: IntBox, d: Int) {
    b.v += d
}

fun copy(dst: IntBox, src: IntBox) {
    dst.v = src.v
}

fun sum(a: IntBox, b: IntBox): Int = a.v + b.v

fun swap(a: IntBox, b: IntBox) {
    val t = a.v
    a.v = b.v
    b.v = t
}

fun wrap(b: IntBox, d: Int): Int {
    b.v = Int.MAX_VALUE
    b.v += d
    return b.v
}

class IntBox {
    @JvmField var v: Int = 0

    fun twice(): Int = this.v * 2

    fun reset() {
        this.v = 0
    }

    fun addGet(d: Int): Int {
        this.v += d
        return this.v
    }
}
