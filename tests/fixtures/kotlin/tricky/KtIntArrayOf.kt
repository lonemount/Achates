// achates-fixture
// source: tricky-source
// feature: KtIntArrayOf
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:array-literal

package tricky

// `intArrayOf(1, 2, 3)` is not a call: kotlinc writes a `newarray` and, for each element, `dup; index; value; iastore`, the
// stack form of an array literal (`dup` of a reference, L22 and decision "M3-T1a" item 11), and `longArrayOf` and `byteArrayOf` the
// same with `lastore` and `bastore`. The array is fresh, so it may be read, written, and returned (docs/ownership.md section 6,
// `fresh-allocations`). An element that is an expression of the parameters is evaluated in order, and a `byteArrayOf` constant
// out of range is a compile-time truncation that the source spells with `toByte()`.
fun three(): IntArray = intArrayOf(1, 2, 3)

fun threeSum(): Int {
    val a = intArrayOf(1, 2, 3)
    return a[0] + a[1] + a[2]
}

fun fromParams(x: Int, y: Int): IntArray = intArrayOf(x, y, x + y, x - y)

fun fromParamsSum(x: Int, y: Int): Int {
    val a = intArrayOf(x, y, x * y)
    return a[0] + a[1] + a[2]
}

fun emptyLit(): IntArray = intArrayOf()

fun emptyLen(): Int = intArrayOf().size

fun oneElement(x: Int): IntArray = intArrayOf(x)

fun longLit(x: Long): LongArray = longArrayOf(x, 1L, -x)

fun longLitSum(x: Long): Long {
    val a = longArrayOf(x, 2L, x * 3L)
    return a[0] + a[1] + a[2]
}

fun byteLit(x: Int): ByteArray = byteArrayOf(x.toByte(), 127, -128, 1)

fun byteLitSum(x: Int): Int {
    val a = byteArrayOf(x.toByte(), 127, -128)
    return a[0] + a[1] + a[2]
}

fun shortLitSum(x: Int): Int {
    val a = shortArrayOf(x.toShort(), 32767, -32768)
    return a[0] + a[1] + a[2]
}

fun charLitSum(x: Int): Int {
    val a = charArrayOf(x.toChar(), 'a', '￿')
    return a[0].code + a[1].code + a[2].code
}

fun boolLitCount(x: Boolean): Int {
    val a = booleanArrayOf(x, true, false)
    var n = 0
    for (b in a) {
        if (b) {
            n++
        }
    }
    return n
}

fun litThenWrite(x: Int): Int {
    val a = intArrayOf(5, 6, 7)
    a[1] = x
    a[x and 1] += 10
    return a[0] * 100 + a[1] * 10 + a[2]
}

fun litIndexed(i: Int): Int = intArrayOf(10, 20, 30)[i]

fun litIndexedLong(i: Int): Long = longArrayOf(10L, 20L, 30L)[i]

fun litLength(x: Int): Int = intArrayOf(x, x, x, x, x).size

fun litOrder(x: Int): IntArray {
    var i = x
    return intArrayOf(i, i++, i, ++i)
}

fun litBig(x: Int): Int {
    val a = intArrayOf(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)
    return a[x and 15] + a[19]
}
