// achates-fixture
// source: tricky-source
// feature: ArrEnhancedFor
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:enhanced-for, pitfall:signed-bytes
// method: sum
// method: sumLong
// method: sumBytes
// method: sumUnsignedBytes
// method: sumChars
// method: sumShorts
// method: countTrue
// method: max
// method: firstNegative
// method: sumUntil
// method: sumNonNegative
// method: noWrite
// method: dot
// method: sumRows
// method: countEmptyRows
// method: zeroFirst

//
//
//
//
//
//
//
//
//
package tricky

// Twin of the Java file. `for (x in a)` over a primitive array is an index loop in Kotlin too, and the loop variable is a `val`: `noWrite`
// copies it into a `var` and changes the copy. A `Byte` added to an `Int` is sign-extended, and `b.toInt() and 0xff` is the unsigned value.
// `for (row in m)` over an `Array<IntArray>` is `aload m; checkcast [Ljava/lang/Object;; arraylength` (kotlinc's generic Array<T>). M3 refused
// every `checkcast` (decision "M3-S2" item 9); from M4 ir-spec L36 lifts one that cannot throw, and a cast of an `[[I` to
// `[Ljava/lang/Object;` cannot (an array of arrays is an array of `Object`). `sumRows`, `countEmptyRows` and `zeroFirst` are ACCEPT parts, as
// `rows`, `sumAll` and `fillAll` of spec/ArrNested.kt are, and as the Java twin's `for (int[] row : m)`, which has no `checkcast`, always was.
fun sum(a: IntArray): Int {
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun sumLong(a: LongArray): Long {
    var s = 0L
    for (x in a) {
        s += x
    }
    return s
}

fun sumBytes(a: ByteArray): Int {
    var s = 0
    for (b in a) {
        s += b
    }
    return s
}

fun sumUnsignedBytes(a: ByteArray): Int {
    var s = 0
    for (b in a) {
        s += b.toInt() and 0xff
    }
    return s
}

fun sumChars(a: CharArray): Int {
    var s = 0
    for (c in a) {
        s += c.code
    }
    return s
}

fun sumShorts(a: ShortArray): Int {
    var s = 0
    for (v in a) {
        s += v
    }
    return s
}

fun countTrue(a: BooleanArray): Int {
    var n = 0
    for (b in a) {
        if (b) {
            n++
        }
    }
    return n
}

fun max(a: IntArray): Int {
    var m = Int.MIN_VALUE
    for (x in a) {
        if (x > m) {
            m = x
        }
    }
    return m
}

fun firstNegative(a: IntArray): Int {
    var i = 0
    for (x in a) {
        if (x < 0) {
            return i
        }
        i++
    }
    return -1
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

fun sumNonNegative(a: IntArray): Int {
    var s = 0
    for (x in a) {
        if (x < 0) {
            continue
        }
        s += x
    }
    return s
}

fun noWrite(a: IntArray) {
    for (x in a) {
        var y = x
        y = y + 1
        y++
    }
}

fun dot(a: IntArray, b: IntArray): Int {
    var s = 0
    for (x in a) {
        for (y in b) {
            s += x * y
        }
    }
    return s
}

fun sumRows(m: Array<IntArray>): Int {
    var s = 0
    for (row in m) {
        for (x in row) {
            s += x
        }
    }
    return s
}

fun countEmptyRows(m: Array<IntArray>): Int {
    var n = 0
    for (row in m) {
        if (row.size == 0) {
            n++
        }
    }
    return n
}

fun zeroFirst(m: Array<IntArray>) {
    for (row in m) {
        row[0] = 0
    }
}
