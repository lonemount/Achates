// achates-fixture
// source: jvm-spec
// feature: KtArrayParams
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:nonnull-params

package spec

// `IntArray`, `LongArray` and `ByteArray` parameters, read and written in place, each with kotlinc's
// `Intrinsics.checkNotNullParameter` at the start (L29 of docs/ir-spec.md: a `check.nonnull` that is a no-op under
// `nonnull(p)`). Every method borrows its arrays and moves no reference: no array is stored into another or returned
// (docs/ownership.md section 6, `params-borrowed`). The writes show in the final heap, which is where the model must agree
// with the JVM: a write before a bad index stays (`fillThenBad`), a byte store truncates (`setByte`), and `ByteArray`
// elements read back sign-extended (`sumBytes`). Two parameters may be one array on the JVM; the methods that take two do not
// depend on it being two (`addInto` reads the element it writes next).
fun sumInt(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumLong(a: LongArray): Long {
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun sumBytes(a: ByteArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun fillInt(a: IntArray, v: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = v
        i++
    }
}

fun fillLong(a: LongArray, v: Long) {
    var i = 0
    while (i < a.size) {
        a[i] = v
        i++
    }
}

fun fillByte(a: ByteArray, v: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = v.toByte()
        i++
    }
}

fun setByte(a: ByteArray, i: Int, v: Int) {
    a[i] = v.toByte()
}

fun setLongFromInt(a: LongArray, i: Int, v: Int) {
    a[i] = v.toLong()
}

fun swap(a: IntArray, i: Int, j: Int) {
    val t = a[i]
    a[i] = a[j]
    a[j] = t
}

fun reverseInt(a: IntArray) {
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

fun reverseLong(a: LongArray) {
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

fun reverseByte(a: ByteArray) {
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

fun addInto(a: IntArray, b: IntArray) {
    var i = 0
    while (i < a.size && i < b.size) {
        a[i] += b[i]
        i++
    }
}

fun addIntoLong(a: LongArray, b: LongArray) {
    var i = 0
    while (i < a.size && i < b.size) {
        a[i] = a[i] + b[i]
        i++
    }
}

fun copyBytesToInts(dst: IntArray, src: ByteArray) {
    var i = 0
    while (i < dst.size && i < src.size) {
        dst[i] = src[i].toInt()
        i++
    }
}

fun widen(dst: LongArray, src: IntArray) {
    var i = 0
    while (i < dst.size && i < src.size) {
        dst[i] = src[i].toLong()
        i++
    }
}

fun xorBytes(a: ByteArray, key: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = (a[i].toInt() xor key).toByte()
        i++
    }
}

fun fillThenBad(a: IntArray, n: Int) {
    var i = 0
    while (i < n) {
        a[i] = i + 1
        i++
    }
}

fun readWriteSame(a: IntArray, i: Int): Int {
    a[i] = a[i] + 1
    return a[i]
}

fun minMax(a: IntArray): Int {
    if (a.size == 0) {
        return 0
    }
    var lo = a[0]
    var hi = a[0]
    var i = 1
    while (i < a.size) {
        if (a[i] < lo) {
            lo = a[i]
        }
        if (a[i] > hi) {
            hi = a[i]
        }
        i++
    }
    return hi - lo
}

fun countBelow(a: LongArray, limit: Long): Int {
    var n = 0
    var i = 0
    while (i < a.size) {
        if (a[i] < limit) {
            n++
        }
        i++
    }
    return n
}

fun clearAll(a: IntArray, b: LongArray, c: ByteArray) {
    var i = 0
    while (i < a.size) {
        a[i] = 0
        i++
    }
    i = 0
    while (i < b.size) {
        b[i] = 0L
        i++
    }
    i = 0
    while (i < c.size) {
        c[i] = 0
        i++
    }
}
