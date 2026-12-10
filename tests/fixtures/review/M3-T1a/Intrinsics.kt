// achates-fixture
// source: promoted:review-M3-T1a
// feature: Intrinsics
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: total([I)I
// method: size([I)I
// method: maybe([I)I
// method: bump([BI)V
// method: flags([ZI)Z
// method: chars([CI)C
// method: narrow(BCS)I
// method: retByte(I)B
// method: varargs([I)I
// method: idx([I)I
// method: firstOrNull([I)I
// method: fill([JJ)V
// method: mk(I)[I
// bound: n in -3..40
// method: lit()[I
// method: whenNull([I)I
// method: letSize([I)I
// method: bools([ZI)I
// method: shorts([SII)V
// method: longs([JI)J
// method: twoD([[II)I
// method: nested([I[I)I
// method: byteParam(B[B)I
// method: priv([I)I
// method: box([Ljava/lang/Integer;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:[Ljava/lang/Integer;
// evidence: none
// method: callPriv([I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: grid(I)[[I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: last([I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#getLastIndex([I)I
// evidence: none
// method: sumExt([I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#sum([I)I
// evidence: none
// method: ub-*([B)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.UByteArray#getSize-impl([B)I
// evidence: none
package review

// Reviewer fixture (M3-T1a, question 6: L29, and the array code kotlinc writes). `checkNotNullParameter` at the start of
// every public function with an array parameter (a `check.nonnull` with no line), `a!!` (`dup` and `checkNotNull`),
// `?.`, `?:`, `when (a) { null -> }`, `let`, `for (x in a)`, `indices`, `IntArray(n) { }` and `intArrayOf`, narrow
// parameters and returns, and what is refused: boxed arrays, an extension call, `lastIndex`, a private callee with an
// array parameter, `Array(n) { IntArray(n) }` (`anewarray`), and an unsigned array (a mangled name, `UNKNOWN_EXTERNAL`
// for the `size` accessor).
fun total(a: IntArray): Int {
    var s = 0
    for (x in a) s += x
    return s
}

fun size(a: IntArray?): Int = a!!.size

fun maybe(a: IntArray?): Int = a?.size ?: -1

fun bump(b: ByteArray, i: Int) {
    b[i] = (b[i] + 1).toByte()
}

fun flags(f: BooleanArray, i: Int): Boolean {
    f[i] = !f[i]
    return f[i]
}

fun chars(c: CharArray, i: Int): Char = (c[i] + 1)

fun narrow(b: Byte, c: Char, s: Short): Int = b + c.code + s

fun retByte(x: Int): Byte = x.toByte()

fun varargs(vararg v: Int): Int = v.size

fun idx(a: IntArray): Int {
    var s = 0
    for (i in a.indices) s += a[i]
    return s
}

fun last(a: IntArray): Int = a[a.lastIndex]

fun grid(n: Int): Array<IntArray> = Array(n) { IntArray(n) }

fun firstOrNull(a: IntArray?): Int = if (a == null || a.isEmpty()) 0 else a[0]

fun fill(a: LongArray, v: Long) {
    for (i in a.indices) a[i] = v
}

fun box(a: Array<Int>): Int = a.size

private fun priv(a: IntArray): Int = a.size
fun callPriv(a: IntArray): Int = priv(a)

fun sumExt(a: IntArray): Int = a.sum()

fun mk(n: Int): IntArray = IntArray(n) { it * 2 }

fun lit(): IntArray = intArrayOf(1, 2, 3)

@OptIn(ExperimentalUnsignedTypes::class)
fun ub(a: UByteArray): Int = a.size

fun whenNull(a: IntArray?): Int = when (a) {
    null -> 0
    else -> a.size
}

fun letSize(a: IntArray?): Int = a?.let { it.size } ?: -1

fun bools(b: BooleanArray, i: Int): Int = if (b[i]) 1 else 0

fun shorts(s: ShortArray, i: Int, v: Int) {
    s[i] = v.toShort()
}

fun longs(l: LongArray, i: Int): Long = l[i] + 1L

fun twoD(g: Array<IntArray>, i: Int): Int = g[i].size

fun nested(a: IntArray, b: IntArray): Int {
    var s = 0
    for (x in a) for (y in b) s += x * y
    return s
}

fun byteParam(b: Byte, a: ByteArray): Int {
    a[0] = b
    return a[0] + 0
}
