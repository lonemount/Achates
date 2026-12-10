// achates-fixture
// source: jvm-spec
// feature: TvArrays
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-arrays, corner:tv-narrowing
// method: freshLen
// bound: n in -3..40
// method: zeroLen
// method: storeByte
// method: storeShort
// method: storeChar
// method: storeBool
// method: storeLong
// method: writeByte
// method: writeShort
// method: writeChar
// method: writeBool
// method: writeInt
// method: writeLong
// method: readBack
// method: rowLen
// method: sumRows
// method: nullLocal
// method: sum
// method: sumEmpty
// method: fill

package spec

// Twin of the Java file (M12-F1): arrays. `IntArray(n)` is newarray (a negative n is NegativeArraySizeException), element stores of each
// narrow type keep the low bits, `Array<IntArray>` arrives as a parameter (a two-dimensional array that a caller built; Kotlin has no
// `new int[n][m]` outside `Array(n) { ... }`, which writes a loop of stores of objects, and that is not what this fixture is about).
fun freshLen(n: Int): Int {
    val a = IntArray(n)
    return a.size
}
fun zeroLen(): Int = IntArray(0).size
fun storeByte(v: Int): Int {
    val a = ByteArray(2)
    a[0] = v.toByte()
    a[1] = (v shr 8).toByte()
    return a[0] * 1000 + a[1]
}
fun storeShort(v: Int): Int {
    val a = ShortArray(1)
    a[0] = v.toShort()
    return a[0].toInt()
}
fun storeChar(v: Int): Int {
    val a = CharArray(1)
    a[0] = v.toChar()
    return a[0].code
}
fun storeBool(v: Int): Int {
    val a = BooleanArray(2)
    a[1] = (v and 1) != 0
    a[0] = a[1]
    return (if (a[0]) 1 else 0) + (if (a[1]) 2 else 0)
}
fun storeLong(v: Long): Long {
    val a = LongArray(3)
    a[2] = v
    a[0] = v shr 32
    return a[0] + a[2] + a[1]
}
fun writeByte(a: ByteArray, i: Int, v: Int) { a[i] = v.toByte() }
fun writeShort(a: ShortArray, i: Int, v: Int) { a[i] = v.toShort() }
fun writeChar(a: CharArray, i: Int, v: Int) { a[i] = v.toChar() }
fun writeBool(a: BooleanArray, i: Int, v: Boolean) { a[i] = v }
fun writeInt(a: IntArray, i: Int, v: Int) { a[i] = v }
fun writeLong(a: LongArray, i: Int, v: Long) { a[i] = v }
fun readBack(a: IntArray, i: Int): Int = a[i]
fun rowLen(g: Array<IntArray>, i: Int): Int = g[i].size
fun sumRows(g: Array<IntArray>): Int {
    var s = 0
    var i = 0
    while (i < g.size) {
        s += g[i].size
        i++
    }
    return s
}
fun nullLocal(z: Boolean, i: Int): Int {
    val a: IntArray? = if (z) null else IntArray(3)
    return a!![i]
}
fun sum(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}
fun sumEmpty(): Int = sum(IntArray(0))
fun fill(n: Int): Int {
    val a = IntArray(n and 15)
    var i = 0
    while (i < a.size) {
        a[i] = i * i
        i++
    }
    return sum(a)
}
