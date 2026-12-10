// achates-fixture
// source: jvm-spec
// feature: TvTypesParams
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-type-letters

package spec

// Twin of the Java file (M12-F1): every type letter of a parameter, a result and a field. Kotlin's Boolean, Byte, Short, Char, Int and Long
// are the JVM's Z, B, S, C, I and J in a descriptor; the properties are @JvmField so that the field is read directly.
fun idZ(x: Boolean): Boolean = x
fun idB(x: Byte): Byte = x
fun idS(x: Short): Short = x
fun idC(x: Char): Char = x
fun idI(x: Int): Int = x
fun idJ(x: Long): Long = x
fun notZ(x: Boolean): Boolean = !x
fun widenB(x: Byte): Int = x.toInt()
fun widenS(x: Short): Int = x.toInt()
fun widenC(x: Char): Int = x.code
fun widenIJ(x: Int): Long = x.toLong()
fun narrowB(x: Int): Byte = x.toByte()
fun narrowS(x: Int): Short = x.toShort()
fun narrowC(x: Int): Char = x.toChar()
fun isNeg(x: Int): Boolean = x < 0
fun mixed(z: Boolean, b: Byte, s: Short, c: Char, i: Int, j: Long): Int {
    var r = if (z) 1 else 0
    r += b
    r += s
    r += c.code
    r += i
    r += j.toInt()
    return r
}
fun firstZ(a: BooleanArray): Boolean = a[0]
fun firstB(a: ByteArray): Byte = a[0]
fun firstS(a: ShortArray): Short = a[0]
fun firstC(a: CharArray): Char = a[0]
fun firstI(a: IntArray): Int = a[0]
fun firstJ(a: LongArray): Long = a[0]
fun lenOf(a: ByteArray): Int = a.size
fun getAll(c: Cell): Int = c.i + c.b + c.s + c.c.code + (if (c.z) 1 else 0) + c.j.toInt()
fun setAll(c: Cell, v: Int) {
    c.z = (v and 1) != 0
    c.b = v.toByte()
    c.s = v.toShort()
    c.c = v.toChar()
    c.i = v
    c.j = v.toLong()
}
fun firstOf(c: Cell): Int = c.a[0]

class Cell {
    @JvmField var z: Boolean = false
    @JvmField var b: Byte = 0
    @JvmField var s: Short = 0
    @JvmField var c: Char = '\u0000'
    @JvmField var i: Int = 0
    @JvmField var j: Long = 0
    @JvmField var a: IntArray = IntArray(4)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell {
            val c = Cell()
            c.z = (seed and 1) != 0
            c.b = (seed * 37).toByte()
            c.s = (seed * 4001).toShort()
            c.c = (seed * 20011).toChar()
            c.i = seed * 1000003
            c.j = seed * 4000000007L
            c.a = intArrayOf(seed, 2, 3, 4)
            return c
        }
    }
}
