// achates-fixture
// source: jvm-spec
// feature: StackDupField
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file, for the forms Kotlin can write: it has no assignment as an expression, so `r = (o.f = v)` and the
// chained stores are not here, but an increment or a decrement of a field used as a value is, for an Int, a Long and a Byte
// field, and so is a compound assignment. kotlinc keeps the old value in a local and writes no `dup`, `dup_x1` or `dup2_x1`
// for them (checked on the class file), so the instructions are the Java file's; this twin is the source forms.
class Cell {
    @JvmField var i: Int = 0
    @JvmField var j: Int = 0
    @JvmField var l: Long = 0L
    @JvmField var m: Long = 0L
    @JvmField var b: Byte = 0
}

fun postInc(c: Cell): Int = c.i++

fun preInc(c: Cell): Int = ++c.i

fun postDec(c: Cell): Int = c.i--

fun postIncLong(c: Cell): Long = c.l++

fun preDecLong(c: Cell): Long = --c.l

fun postIncByte(c: Cell): Byte = c.b++

fun compound(c: Cell, x: Int) {
    c.i += x
    c.j -= x
    c.i = c.i xor c.j
}

fun compoundLong(c: Cell, x: Long) {
    c.l += x
    c.m = c.m shl 3
    c.l = c.l or c.m
}
