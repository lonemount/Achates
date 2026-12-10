// achates-fixture
// source: jvm-spec
// feature: CallNarrowArgs
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: fromConv
// method: fromParam
// method: fromArray
// method: fromCall
// method: fromWiden
// method: fromConst
// method: fromLocals
// method: fromTernary
// method: fromField
// method: setAll
// method: make
// method: Cell#<init>(BSC)V
// method: Cell#set(BSC)V
// method: Cell#sum()I

package spec

// Twin of the Java file: calls of functions with `Byte`, `Short` and `Char` parameters, the argument shown to be in range by one
// of the forms of docs/ir-spec.md 3.2.3 (a conversion, a parameter, an array element, a call's result, a constant, a local that is
// only assigned such values, a conditional over two parameters, a field). `fromWiden` passes `a.toShort()`, which kotlinc writes as
// an `i2s` (a `Byte` is in range of a `Short` anyway).
fun inc(b: Byte): Byte = (b + 1).toByte()

fun sumB(a: Byte, b: Byte): Int = a + b

fun sumS(a: Short, b: Short): Int = a * b

fun useC(c: Char): Int = c.code

fun fromConv(x: Int): Int = sumB(x.toByte(), (x shr 3).toByte()) + sumS(x.toShort(), (x shr 9).toShort()) + useC(x.toChar())

fun fromParam(a: Byte, b: Byte, s: Short, c: Char): Int = sumB(a, b) + sumS(s, s) + useC(c)

fun fromArray(bs: ByteArray, ss: ShortArray, cs: CharArray, i: Int): Int =
    sumB(bs[i], bs[i + 1]) + sumS(ss[i], ss[i + 1]) + useC(cs[i])

fun fromCall(a: Byte): Int = sumB(inc(a), a)

fun fromWiden(a: Byte, b: Byte): Int = sumS(a.toShort(), b.toShort())

fun fromConst(): Int = sumB(100.toByte(), (-100).toByte()) + sumS(30000.toShort(), (-2).toShort()) + useC('x')

fun fromLocals(x: Int): Int {
    val t = x.toByte()
    val u = (t * 3).toShort()
    val k = (x + u).toChar()
    return sumB(t, t) + sumS(u, t.toShort()) + useC(k)
}

fun fromTernary(f: Boolean, a: Byte, b: Byte): Int = sumB(if (f) a else b, a)

fun fromField(c: Cell): Int = sumB(c.b, c.b) + sumS(c.s, c.b.toShort()) + useC(c.c)

fun setAll(c: Cell, x: Int) {
    c.set(x.toByte(), x.toShort(), x.toChar())
}

fun make(x: Int): Int = Cell(x.toByte(), (x * 300).toShort(), (x * 7000).toChar()).sum()

class Cell(@JvmField var b: Byte, @JvmField var s: Short, @JvmField var c: Char) {
    fun set(b: Byte, s: Short, c: Char) {
        this.b = b
        this.s = s
        this.c = c
    }

    fun sum(): Int = b + s + c.code

    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed.toByte(), (seed * 300).toShort(), (seed * 7000).toChar())
    }
}
