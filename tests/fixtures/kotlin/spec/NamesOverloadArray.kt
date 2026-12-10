// achates-fixture
// source: jvm-spec
// feature: NamesOverloadArray
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: overloads of `sum` over `IntArray`, `LongArray`, `ByteArray`, `CharArray`, `BooleanArray`, `Array<IntArray>`
// and an `IntArray` with an index, and of `twice` with an array as the result. The suffix spells each by its descriptor.
fun sum(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += a[i]
    }
    return s
}

fun sum(a: LongArray): Int {
    var s = 0L
    for (i in a.indices) {
        s += a[i]
    }
    return s.toInt()
}

fun sum(a: ByteArray): Int {
    var s = 0
    for (i in a.indices) {
        s += a[i]
    }
    return s
}

fun sum(a: CharArray): Int {
    var s = 0
    for (i in a.indices) {
        s += a[i].code
    }
    return s
}

fun sum(a: BooleanArray): Int {
    var s = 0
    for (i in a.indices) {
        if (a[i]) {
            s += 1
        }
    }
    return s
}

fun sum(m: Array<IntArray>): Int {
    var s = 0
    for (i in 0 until m.size) {
        for (j in 0 until m[i].size) {
            s += m[i][j]
        }
    }
    return s
}

fun sum(a: IntArray, from: Int): Int {
    var s = 0
    for (i in from until a.size) {
        s += a[i]
    }
    return s
}

fun twice(a: IntArray): IntArray {
    val r = IntArray(a.size)
    for (i in a.indices) {
        r[i] = a[i] * 2
    }
    return r
}

fun twice(a: LongArray): LongArray {
    val r = LongArray(a.size)
    for (i in a.indices) {
        r[i] = a[i] * 2L
    }
    return r
}

fun callAll(a: IntArray, b: LongArray, c: ByteArray, m: Array<IntArray>): Int = sum(a) + sum(b) + sum(c) + sum(m) + sum(a, 1)

fun callTwice(a: IntArray, b: LongArray): Int = twice(a).size + twice(b).size
