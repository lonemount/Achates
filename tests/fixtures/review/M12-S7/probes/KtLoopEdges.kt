// source: promoted:review-M12-S7
// feature: KtLoopEdges
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// method: usEnd-*(SSI)S
// method: sEnd(SSI)S
// method: usCount-*(SSI)I
// bound: k in 0..15
// method: sCount(SSI)I
// bound: k in 0..15
// method: ubSum-*(BB)I
// method: bSum(BB)I
// method: usDown-*(SSI)I
// bound: k in 0..15
// method: sDown(SSI)I
// bound: k in 0..15
// method: uTop-*(I)I
// bound: n in 0..20
// method: iTop(I)I
// bound: n in 0..20
// method: uBottom-*(I)I
// bound: n in 0..20
// method: iBottom(I)I
// bound: n in 0..20
// method: usNested-*(SI)I
// bound: n in 0..12
// method: sNested(SI)I
// bound: n in 0..12
// method: step(I)I
// method: usCall-*(SSI)I
// bound: k in 0..15
// method: sCall(SSI)I
// bound: k in 0..15
// method: ubDiv-*(BBI)I
// method: bDiv(BBI)I
// method: ubFill-*([IBB)I
// method: bFill([IBB)I
// method: usLate-*(SSI)I
// bound: k in 0..15
// method: sLate(SSI)I
// bound: k in 0..15

package review

// Reviewer fixture (M12-S7, round 1): the loops of tests/fixtures/kotlin/tricky/KtUnsignedForRange.kt at the edges the review
// names, each as an unsigned method and its signed twin. The property: the IR semantics (lean/AchatesExec/Sem, `St.bind` since
// M12-S7 an update in place) runs every row to the JVM's value inside the harness's per-row timeout, and the model agrees.
//  - usCount/sCount, usDown/sDown, usCall/sCall, usLate/sLate take a start `a`, a length `n` and a selector `k`. With k == 0
//    (one value of the sixteen the header leaves, so that the long rows stay a small part of a deep run) the range ends at the
//    type's last value: with a at the type's first value it is the whole 16-bit type, 65536 passes (0..65535 unsigned,
//    -32768..32767 signed). Otherwise it is `a..a + (n and 31)`: length 1 when the masked n is 0, at most 32 passes, and
//    length 0 when a + n leaves the type (the end wraps to before the start).
//  - ubSum/bSum: the 8-bit twins, every pair of edge values (length 0, 1 and the whole type).
//  - uTop/iTop, uBottom/iBottom: the bound is the type's last value (4294967295u, Int.MAX_VALUE, 0u, Int.MIN_VALUE); a counter
//    that stepped past it would wrap and never leave.
//  - usNested/sNested: a nested loop with a labelled `continue` and a labelled `break`.
//  - usCall/sCall: a lifted call in the body, 65536 calls in the longest row.
//  - ubDiv/bDiv: an ArithmeticException in the body, at the pass where the counter meets `d`.
//  - ubFill/bFill: an array store in the body; the row's array is shorter than the range, so the store throws part way.
//  - usLate/sLate: the counter and the sum are the last of many locals assigned before the loop, and none of the earlier ones
//    is read in the body (an update in place walks past them at every pass).

fun usEnd(a: UShort, n: UShort, k: Int): UShort = if (k == 0) UShort.MAX_VALUE else (a + (n and 31u)).toUShort()

fun sEnd(a: Short, n: Short, k: Int): Short = if (k == 0) Short.MAX_VALUE else (a + (n.toInt() and 31)).toShort()

fun usCount(a: UShort, n: UShort, k: Int): Int {
    val b = usEnd(a, n, k)
    var s = 0
    for (i in a..b) s += 1
    return s
}

fun sCount(a: Short, n: Short, k: Int): Int {
    val b = sEnd(a, n, k)
    var s = 0
    for (i in a..b) s += 1
    return s
}

fun ubSum(a: UByte, b: UByte): Int {
    var s = 0
    for (i in a..b) s = s * 31 + i.toInt()
    return s
}

fun bSum(a: Byte, b: Byte): Int {
    var s = 0
    for (i in a..b) s = s * 31 + i
    return s
}

fun usDown(a: UShort, n: UShort, k: Int): Int {
    val b: UShort = if (k == 0) UShort.MIN_VALUE else (a - (n and 31u)).toUShort()
    var s = 0
    for (i in a downTo b) s = s * 31 + i.toInt()
    return s
}

fun sDown(a: Short, n: Short, k: Int): Int {
    val b: Short = if (k == 0) Short.MIN_VALUE else (a - (n.toInt() and 31)).toShort()
    var s = 0
    for (i in a downTo b) s = s * 31 + i
    return s
}

fun uTop(n: UInt): UInt {
    var s = 0u
    for (i in (UInt.MAX_VALUE - n)..UInt.MAX_VALUE) s = s * 31u + i
    return s
}

fun iTop(n: Int): Int {
    var s = 0
    for (i in (Int.MAX_VALUE - n)..Int.MAX_VALUE) s = s * 31 + i
    return s
}

fun uBottom(n: UInt): UInt {
    var s = 0u
    for (i in n downTo 0u) s = s * 31u + i
    return s
}

fun iBottom(n: Int): Int {
    var s = 0
    for (i in (Int.MIN_VALUE + n) downTo Int.MIN_VALUE) s = s * 31 + i
    return s
}

fun usNested(a: UShort, n: Int): Int {
    var c = 0
    val lo = a.toUInt()
    outer@ for (i in lo..lo + n.toUInt()) {
        for (j in 0u..i) {
            if (j > 5u) continue@outer
            if (c > 40) break@outer
            c++
        }
    }
    return c
}

fun sNested(a: Short, n: Int): Int {
    var c = 0
    val lo = a.toInt()
    outer@ for (i in lo..lo + n) {
        for (j in 0..i) {
            if (j > 5) continue@outer
            if (c > 40) break@outer
            c++
        }
    }
    return c
}

fun step(x: Int): Int = x * 31 + 7

fun usCall(a: UShort, n: UShort, k: Int): Int {
    val b = usEnd(a, n, k)
    var s = 0
    for (i in a..b) s = step(s)
    return s
}

fun sCall(a: Short, n: Short, k: Int): Int {
    val b = sEnd(a, n, k)
    var s = 0
    for (i in a..b) s = step(s)
    return s
}

fun ubDiv(a: UByte, b: UByte, d: Int): Int {
    var s = 0
    for (i in a..b) s += 1000 / (d - i.toInt())
    return s
}

fun bDiv(a: Byte, b: Byte, d: Int): Int {
    var s = 0
    for (i in a..b) s += 1000 / (d - i)
    return s
}

fun ubFill(xs: IntArray, a: UByte, b: UByte): Int {
    var k = 0
    for (i in a..b) {
        xs[i.toInt()] = k
        k++
    }
    return k
}

fun bFill(xs: IntArray, a: Byte, b: Byte): Int {
    var k = 0
    for (i in a..b) {
        xs[i.toInt()] = k
        k++
    }
    return k
}

fun usLate(a: UShort, n: UShort, k: Int): Int {
    val b = usEnd(a, n, k)
    val p0 = a.toInt() + 1; val p1 = p0 * 3; val p2 = p1 - 5; val p3 = p2 xor 9; val p4 = p3 + p0; val p5 = p4 * 7
    val p6 = p5 - p1; val p7 = p6 or 2; val p8 = p7 + p2; val p9 = p8 * 5; val q0 = p9 - 1; val q1 = q0 * 3
    val q2 = q1 - 5; val q3 = q2 xor 9; val q4 = q3 + q0; val q5 = q4 * 7; val q6 = q5 - q1; val q7 = q6 or 2
    val q8 = q7 + q2; val q9 = q8 * 5
    var s = q9
    for (i in a..b) s = s * 31 + 1
    return s + p0 + p1 + p2 + p3 + p4 + p5 + p6 + p7 + p8 + p9 + q0 + q1 + q2 + q3 + q4 + q5 + q6 + q7 + q8
}

fun sLate(a: Short, n: Short, k: Int): Int {
    val b = sEnd(a, n, k)
    val p0 = a.toInt() + 1; val p1 = p0 * 3; val p2 = p1 - 5; val p3 = p2 xor 9; val p4 = p3 + p0; val p5 = p4 * 7
    val p6 = p5 - p1; val p7 = p6 or 2; val p8 = p7 + p2; val p9 = p8 * 5; val q0 = p9 - 1; val q1 = q0 * 3
    val q2 = q1 - 5; val q3 = q2 xor 9; val q4 = q3 + q0; val q5 = q4 * 7; val q6 = q5 - q1; val q7 = q6 or 2
    val q8 = q7 + q2; val q9 = q8 * 5
    var s = q9
    for (i in a..b) s = s * 31 + 1
    return s + p0 + p1 + p2 + p3 + p4 + p5 + p6 + p7 + p8 + p9 + q0 + q1 + q2 + q3 + q4 + q5 + q6 + q7 + q8
}
