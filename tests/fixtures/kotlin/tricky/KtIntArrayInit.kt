// achates-fixture
// source: tricky-source
// feature: KtIntArrayInit
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:array-init-lambda, corner:negative-array-size
// method: doubled
// bound: n in -5..40
// method: squares
// bound: n in -5..40
// method: constant
// bound: n in -5..40
// method: zeroFilled
// bound: n in -5..40
// method: offset
// bound: n in -5..40
// method: longs
// bound: n in -5..40
// method: bytes
// bound: n in -5..40
// method: bytesSum
// bound: n in -5..40
// method: shorts
// bound: n in -5..40
// method: chars
// bound: n in -5..40
// method: booleans
// bound: n in -5..40
// method: sumOfInit
// bound: n in -5..40
// method: initFromArray
// method: initReversed
// method: initPrefix
// method: initBranch
// bound: n in -5..40
// method: initLenOnly
// bound: n in -5..40
// method: initNested
// bound: n in -5..12
// method: initThenWrite
// bound: n in -5..40

package tricky

// `IntArray(n) { it * 2 }` is an inline function of the standard library: no lambda object and no call, but a `newarray` of `n`
// elements (a negative `n` throws NegativeArraySizeException before the first element) followed by a counted loop that
// stores `init(i)` into element `i`. The lambda body is inlined, and may read the index `it` and the parameters. The array is
// fresh, so it may be returned. The array is complete when the loop ends, so no element is ever read before it is written
// by the initialiser. `n` is bounded for the cost of the array, not for its meaning: the edge below zero stays in the range.
fun doubled(n: Int): IntArray = IntArray(n) { it * 2 }

fun squares(n: Int): IntArray = IntArray(n) { it * it }

fun constant(n: Int): IntArray = IntArray(n) { 7 }

fun zeroFilled(n: Int): IntArray = IntArray(n)

fun offset(n: Int, k: Int): IntArray = IntArray(n) { it + k }

fun longs(n: Int): LongArray = LongArray(n) { it.toLong() * it }

fun bytes(n: Int): ByteArray = ByteArray(n) { (it * 3).toByte() }

fun bytesSum(n: Int): Int {
    val a = ByteArray(n) { (it * 37).toByte() }
    var s = 0
    for (b in a) {
        s += b
    }
    return s
}

fun shorts(n: Int): ShortArray = ShortArray(n) { (it * 1000).toShort() }

fun chars(n: Int): CharArray = CharArray(n) { ('a' + it) }

fun booleans(n: Int): BooleanArray = BooleanArray(n) { it % 2 == 0 }

fun sumOfInit(n: Int): Int {
    val a = IntArray(n) { it + 1 }
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun initFromArray(a: IntArray, k: Int): IntArray = IntArray(a.size) { a[it] * k }

fun initReversed(a: IntArray): IntArray = IntArray(a.size) { a[a.size - 1 - it] }

fun initPrefix(a: IntArray): IntArray {
    var s = 0
    return IntArray(a.size) {
        s += a[it]
        s
    }
}

fun initBranch(n: Int): IntArray = IntArray(n) { if (it % 2 == 0) it else -it }

fun initLenOnly(n: Int): Int = IntArray(n) { it }.size

fun initNested(n: Int): Int {
    val a = IntArray(n) { i ->
        val b = IntArray(i) { j -> j }
        b.size
    }
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun initThenWrite(n: Int): IntArray {
    val a = IntArray(n) { it }
    if (n > 0) {
        a[0] = 99
    }
    return a
}
