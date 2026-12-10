// achates-fixture
// source: tricky-source
// feature: ArrPrefixSum
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:in-place-update, tricky:narrow-compound, pitfall:overflow@int, pitfall:overflow@long, pitfall:signed-bytes
// method: prefix
// method: prefixLong
// method: prefixBytes
// method: prefixShorts
// method: prefixChars
// method: suffix
// method: difference
// method: prefixExclusive
// method: prefixInto
// method: prefixRows

//
//
//
package tricky

// Twin of the Java file. Kotlin has no `+=` on a Byte, Short or Char element (the sum is an Int), so the narrowing is written:
// `(a[i] + a[i - 1]).toByte()`, `.toShort()`, and for a Char `(a[i].code + a[i - 1].code).toChar()`, the same iadd and i2b, i2s
// or i2c as Java's compound assignment. `prefixRows` tests `r < m.size` on an `Array<IntArray>`, which kotlinc writes as
// `checkcast [Ljava/lang/Object;` then `arraylength`; M3 refused `checkcast` (decision "M3-S2" item 9); from M4 ir-spec L36 lifts it, because an `[[I` is an array of `Object` and the
// cast cannot throw, so `prefixRows` is an ACCEPT part.
fun prefix(a: IntArray) {
    var i = 1
    while (i < a.size) {
        a[i] += a[i - 1]
        i++
    }
}

fun prefixLong(a: LongArray) {
    var i = 1
    while (i < a.size) {
        a[i] += a[i - 1]
        i++
    }
}

fun prefixBytes(a: ByteArray) {
    var i = 1
    while (i < a.size) {
        a[i] = (a[i] + a[i - 1]).toByte()
        i++
    }
}

fun prefixShorts(a: ShortArray) {
    var i = 1
    while (i < a.size) {
        a[i] = (a[i] + a[i - 1]).toShort()
        i++
    }
}

fun prefixChars(a: CharArray) {
    var i = 1
    while (i < a.size) {
        a[i] = (a[i].code + a[i - 1].code).toChar()
        i++
    }
}

fun suffix(a: IntArray) {
    var i = a.size - 2
    while (i >= 0) {
        a[i] += a[i + 1]
        i--
    }
}

fun difference(a: IntArray) {
    var i = a.size - 1
    while (i > 0) {
        a[i] -= a[i - 1]
        i--
    }
}

fun prefixExclusive(a: IntArray): Int {
    var s = 0
    var i = 0
    while (i < a.size) {
        val t = a[i]
        a[i] = s
        s += t
        i++
    }
    return s
}

fun prefixInto(src: IntArray, dst: LongArray) {
    var s = 0L
    var i = 0
    while (i < src.size) {
        s += src[i]
        dst[i] = s
        i++
    }
}

fun prefixRows(m: Array<IntArray>) {
    var r = 0
    while (r < m.size) {
        var c = 1
        while (c < m[r].size) {
            m[r][c] += m[r][c - 1]
            c++
        }
        r++
    }
}
