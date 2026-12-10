// achates-fixture
// source: jvm-spec
// feature: FieldChar
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setChar
// method: inc
// method: dec
// method: addTo
// method: copy
// method: isUpper
// method: sum
// method: CharBox#plus(I)I
// method: CharBox#store(I)V

package spec

// Twin of the Java file: `putfield` and `getfield` of a `char` field (descriptor `C`): zero-extended on a read, the low 16 bits
// on a write. `Char.code` and `Int.toChar()` are `i2c` or nothing at all, and `c.v++` runs the field from 65535 to 0.
fun get(b: CharBox): Char = b.v

fun getInt(b: CharBox): Int = b.v.code

fun setInt(b: CharBox, x: Int) {
    b.v = x.toChar()
}

fun setChar(b: CharBox, x: Char) {
    b.v = x
}

fun inc(b: CharBox) {
    b.v++
}

fun dec(b: CharBox) {
    b.v--
}

fun addTo(b: CharBox, d: Int) {
    b.v = b.v + d
}

fun copy(dst: CharBox, src: CharBox) {
    dst.v = src.v
}

fun isUpper(b: CharBox): Boolean = b.v >= 'A' && b.v <= 'Z'

fun sum(a: CharBox, b: CharBox): Int = a.v.code + b.v.code

class CharBox {
    @JvmField var v: Char = '\u0000'

    fun plus(d: Int): Int = this.v.code + d

    fun store(x: Int) {
        this.v = x.toChar()
    }
}
