// achates-fixture
// source: ownership-rule
// feature: OwnParamWriteInPlace
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed
// method: setW
// method: setX
// method: get
// method: tab
// method: OwnParamWriteInPlaceKt#nested
// method: OwnParamWriteInPlaceKt#tabNested
// method: OwnParamWriteInPlaceKt#crossWrite

package ownership

// Twin of the Java file: a parameter's object, `this` included, is borrowed and may be read and written in place through any path.
// `tab` copies an element value through a field (`tab[i] = tab[j]`); `nested` and `tabNested` go through two fields.
class OwnParamWriteInPlace {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)

    fun setW(i: Int, v: Int) {
        this.w[i] = v
    }

    fun setX(v: Int) {
        this.x = v
    }

    fun get(i: Int): Int = this.w[i]

    fun tab(i: Int, j: Int) {
        this.w[i] = this.w[j]
    }
}

fun nested(c: Cell, i: Int, v: Int) {
    c.b.w[i] = v
}

fun tabNested(c: Cell, i: Int, j: Int) {
    c.b.w[i] = c.b.w[j]
}

fun crossWrite(a: Box, b: Box, i: Int) {
    a.w[i] = b.w[i]
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

class Cell {
    @JvmField var b: Box = Box()
}
