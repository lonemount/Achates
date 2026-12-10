// achates-fixture
// source: tricky-source
// feature: ArrCopyLoop
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:two-index-loop, pitfall:bounds-checks

package tricky

// Twin of the Java file; the two-index loops are `while` loops with the second index in a `var`, since a Kotlin `for` has no
// two-variable form. A `Byte` widens to `Int` with `toInt()` and an `Int` narrows with `toByte()`, the same i2b.
fun copy(src: IntArray, dst: IntArray) {
    var i = 0
    while (i < src.size) {
        dst[i] = src[i]
        i++
    }
}

fun copyBounded(src: IntArray, dst: IntArray) {
    val n = if (src.size < dst.size) src.size else dst.size
    var i = 0
    while (i < n) {
        dst[i] = src[i]
        i++
    }
}

fun copyBytes(src: ByteArray, dst: ByteArray) {
    var i = 0
    while (i < src.size) {
        dst[i] = src[i]
        i++
    }
}

fun copyWiden(src: ByteArray, dst: IntArray) {
    var i = 0
    while (i < src.size) {
        dst[i] = src[i].toInt()
        i++
    }
}

fun copyNarrow(src: IntArray, dst: ByteArray) {
    var i = 0
    while (i < src.size) {
        dst[i] = src[i].toByte()
        i++
    }
}

fun reverseInPlace(a: IntArray) {
    var i = 0
    var j = a.size - 1
    while (i < j) {
        val t = a[i]
        a[i] = a[j]
        a[j] = t
        i++
        j--
    }
}

fun reverseBytes(a: ByteArray) {
    var i = 0
    var j = a.size - 1
    while (i < j) {
        val t = a[i]
        a[i] = a[j]
        a[j] = t
        i++
        j--
    }
}

fun reverseChars(a: CharArray) {
    var i = 0
    var j = a.size - 1
    while (i < j) {
        val t = a[i]
        a[i] = a[j]
        a[j] = t
        i++
        j--
    }
}

fun reverseInto(src: IntArray, dst: IntArray) {
    val n = src.size
    var i = 0
    while (i < n) {
        dst[n - 1 - i] = src[i]
        i++
    }
}

fun rotateLeft(a: IntArray) {
    if (a.size < 2) {
        return
    }
    val first = a[0]
    var i = 0
    while (i < a.size - 1) {
        a[i] = a[i + 1]
        i++
    }
    a[a.size - 1] = first
}

fun copyForward(a: IntArray, k: Int) {
    var i = k
    while (i < a.size) {
        a[i] = a[i - k]
        i++
    }
}

fun copyBackward(a: IntArray, k: Int) {
    var i = a.size - 1
    while (i >= k) {
        a[i] = a[i - k]
        i--
    }
}

fun copyOf(a: IntArray): IntArray {
    val r = IntArray(a.size)
    var i = 0
    while (i < a.size) {
        r[i] = a[i]
        i++
    }
    return r
}

fun reversed(a: IntArray): IntArray {
    val r = IntArray(a.size)
    var i = 0
    var j = a.size - 1
    while (j >= 0) {
        r[i] = a[j]
        i++
        j--
    }
    return r
}

fun copyLongs(a: LongArray): LongArray {
    val r = LongArray(a.size)
    var i = 0
    while (i < a.size) {
        r[i] = a[i]
        i++
    }
    return r
}
