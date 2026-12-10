// achates-fixture
// source: tricky-source
// feature: KtForInArray
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:enhanced-for, tricky:indices-loop
// method: sumIn
// method: sumIndices
// method: sumLongIndices
// method: fillIndices
// method: fillSquares
// method: scaleBytes
// method: prefixInPlace
// method: shiftLeft
// method: fromEnd
// method: sumFromOne
// method: firstNegativeIndex
// method: countIf
// method: sumUntil
// method: skipNegative
// method: dotIndices
// method: dotMin
// method: rebound
// method: writeWhileReading
// method: copyOfLoopVar
// method: indicesEmptyOk
// method: nestedIn
// method: nestedIndices
// method: sumRows
// method: sumIndicesRow
// method: fromLastIndex
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky

// `for (x in a)` over a primitive array and `for (i in a.indices)` are not iterator loops: kotlinc writes an index loop over
// the array it read once (`arraylength` at the start), and `a.indices` is `0 until a.size` with the same one read. The array
// and its length are taken before the loop, so a local that is rebound inside the body does not change what the loop walks
// (`rebound`), and a write to an element is seen by the later iterations (`prefixInPlace`, `shiftLeft`). `a.size - 1 downTo 0`
// is the same loop from the end. `a.lastIndex` is no loop but a call (`ArraysKt.getLastIndex([I)I` of the standard library,
// not inlined), and a call whose descriptor has an array has no model before M4: `fromLastIndex` is the one REJECT part,
// `UNKNOWN_EXTERNAL`, and `a.size - 1` is what a method that wants the index writes. The loop variable is a `val`: the body
// copies it to change it.
fun sumIn(a: IntArray): Int {
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun sumIndices(a: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += a[i]
    }
    return s
}

fun sumLongIndices(a: LongArray): Long {
    var s = 0L
    for (i in a.indices) {
        s += a[i] * i
    }
    return s
}

fun fillIndices(a: IntArray) {
    for (i in a.indices) {
        a[i] = i
    }
}

fun fillSquares(a: LongArray) {
    for (i in a.indices) {
        a[i] = i.toLong() * i
    }
}

fun scaleBytes(a: ByteArray, k: Int) {
    for (i in a.indices) {
        a[i] = (a[i] * k).toByte()
    }
}

fun prefixInPlace(a: IntArray) {
    for (i in 1 until a.size) {
        a[i] += a[i - 1]
    }
}

fun shiftLeft(a: IntArray) {
    for (i in 0 until a.size - 1) {
        a[i] = a[i + 1]
    }
}

fun fromEnd(a: IntArray): Int {
    var s = 0
    for (i in a.size - 1 downTo 0) {
        s = s * 3 + a[i]
    }
    return s
}

fun fromLastIndex(a: IntArray): Int {
    var s = 0
    for (i in 0..a.lastIndex) {
        s = s * 5 + a[i]
    }
    return s
}

fun sumFromOne(a: IntArray): Int {
    var s = 0
    for (i in 1 until a.size) {
        s += a[i]
    }
    return s
}

fun firstNegativeIndex(a: IntArray): Int {
    for (i in a.indices) {
        if (a[i] < 0) {
            return i
        }
    }
    return -1
}

fun countIf(a: IntArray, limit: Int): Int {
    var n = 0
    for (x in a) {
        if (x > limit) {
            n++
        }
    }
    return n
}

fun sumUntil(a: IntArray, stop: Int): Int {
    var s = 0
    for (x in a) {
        if (x == stop) {
            break
        }
        s += x
    }
    return s
}

fun skipNegative(a: IntArray): Int {
    var s = 0
    for (x in a) {
        if (x < 0) {
            continue
        }
        s += x
    }
    return s
}

fun dotIndices(a: IntArray, b: IntArray): Int {
    var s = 0
    for (i in a.indices) {
        s += a[i] * b[i]
    }
    return s
}

fun dotMin(a: IntArray, b: IntArray): Int {
    var s = 0
    val n = if (a.size < b.size) a.size else b.size
    for (i in 0 until n) {
        s += a[i] * b[i]
    }
    return s
}

fun rebound(a: IntArray, c: IntArray): Int {
    var b = a
    var s = 0
    for (x in b) {
        s += x
        b = c
    }
    return s
}

fun writeWhileReading(a: IntArray) {
    for (x in a) {
        a[0] = x + 1
    }
}

fun copyOfLoopVar(a: IntArray): Int {
    var s = 0
    for (x in a) {
        var y = x
        y++
        y *= 2
        s += y
    }
    return s
}

fun indicesEmptyOk(a: IntArray): Int {
    var n = 0
    for (i in a.indices) {
        n += i + 1
    }
    return n
}

fun nestedIn(a: IntArray, b: IntArray): Int {
    var s = 0
    for (x in a) {
        for (y in b) {
            s += x xor y
        }
    }
    return s
}

fun nestedIndices(a: IntArray): Int {
    var n = 0
    for (i in a.indices) {
        for (j in 0 until i) {
            if (a[j] > a[i]) {
                n++
            }
        }
    }
    return n
}

fun sumRows(m: Array<IntArray>): Int {
    var s = 0
    for (i in 0 until 3) {
        for (x in m[i]) {
            s += x
        }
    }
    return s
}

fun sumIndicesRow(m: Array<IntArray>, i: Int): Int {
    var s = 0
    for (j in m[i].indices) {
        s += m[i][j]
    }
    return s
}
