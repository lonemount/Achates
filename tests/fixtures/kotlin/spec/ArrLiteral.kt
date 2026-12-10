// achates-fixture
// source: jvm-spec
// feature: ArrLiteral
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: intArrayOf, longArrayOf, byteArrayOf, charArrayOf, shortArrayOf and booleanArrayOf with constant
// elements are newarray followed by dup, index, value, store for each element.
fun three(): IntArray = intArrayOf(1, 2, 3)

fun sumLit(): Int {
    val a = intArrayOf(10, 20, 30, 40)
    return a[0] + a[1] + a[2] + a[3]
}

fun pick(i: Int): Int {
    val t = intArrayOf(5, 4, 3, 2, 1)
    return t[i]
}

fun pickLong(i: Int): Long {
    val t = longArrayOf(1L shl 40, -1L, 0L)
    return t[i]
}

fun bytes(): ByteArray = byteArrayOf(-1, 0, 127, -128)

fun pickByte(i: Int): Int {
    val t = byteArrayOf(-1, 0, 127, -128)
    return t[i].toInt()
}

fun pickChar(i: Int): Int {
    val t = charArrayOf('a', 'z', '￿')
    return t[i].code
}

fun pickShort(i: Int): Int {
    val t = shortArrayOf(-1, 32767, -32768)
    return t[i].toInt()
}

fun pickBool(i: Int): Boolean {
    val t = booleanArrayOf(true, false, true)
    return t[i]
}

fun fromParams(x: Int, y: Int): IntArray = intArrayOf(x, y, x + y)

fun emptyLen(): Int {
    val t = intArrayOf()
    return t.size
}
