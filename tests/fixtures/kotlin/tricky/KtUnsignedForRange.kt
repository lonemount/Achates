// achates-fixture
// source: tricky-source
// feature: KtUnsignedForRange
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-range
// method: toU-*(II)I
// bound: n in 0..20
// method: untilU-*(II)I
// bound: n in 0..20
// method: ltU-*(II)I
// bound: n in 0..20
// method: downU-*(II)I
// bound: n in 0..20
// method: revU-*(II)I
// bound: n in 0..20
// method: revDownU-*(II)I
// bound: n in 0..20
// method: countToU-*(III)I
// bound: n in -3..20
// method: toL-*(JJ)J
// bound: n in 0..20
// method: untilL-*(JJ)J
// bound: n in 0..20
// method: downL-*(JJ)J
// bound: n in 0..20
// method: revL-*(JJ)J
// bound: n in 0..20
// method: revDownL-*(JJ)J
// bound: n in 0..20
// method: toB-*(BB)I
// method: untilB-*(BB)I
// method: downB-*(BB)I
// method: toS-*(SS)I
// bound: a in -20..20, b in -20..20
// method: downS-*(SS)I
// bound: a in -20..20, b in -20..20
// method: revS-*(SS)I
// bound: a in -20..20, b in -20..20
// method: typed-*(II)I
// bound: n in 0..20
// method: literals()I
// method: breaks-*(II)I
// bound: n in 0..20
// method: nested-*(II)I
// bound: n in 0..20
// method: whileCount-*(II)I
// bound: n in -3..20
// method: repeated(I)I
// bound: n in -3..64

package tricky

// `for (i in r)` over an unsigned range written in place: `a..b`, `a..<b`, `a until b`, `a downTo b`, `(a..b).reversed()` and
// `(a downTo b).reversed()` (docs/ir-spec.md 7.2, KU1; decision "M6-T2a-r2"), for `UInt`, `ULong`, `UByte` and `UShort`. A range of `UByte` or
// `UShort` yields `UInt` values. kotlinc compiles each to a counted loop on the bits: an entry test with `UnsignedKt.uintCompare(II)I` /
// `ulongCompare(JJ)I`, a step of `+1` or `-1` (or the reversed direction), and a last-iteration test with `if_icmpeq`/`lcmp` so that the
// counter does not wrap past `2^32-1`/`2^64-1` (`literals` runs `4294967290u..4294967295u` and stops); no range object, no progression, no
// `getProgressionLastElement`. The only calls are the K rows (the two comparisons and the identity constructors, a `UByte` one
// included) and, for `breaks`, the J rows `Integer.remainderUnsigned` and `Integer.compareUnsigned`. So every method is ACCEPT. The
// bounds are written as `a..a + n` with a small `n` (the bit pattern of `n` is 0..20) so that a run is at most 21 iterations whatever `a` is,
// and an `a + n` that wraps gives an empty range. Typed loop variable, `break`, `continue`, a labelled `continue`, a nested loop and
// `repeat` keep the position.

fun toU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in a..a + n) s += i
    return s
}

fun untilU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in a until a + n) s += i
    return s
}

fun ltU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in a..<a + n) s += i * 3u
    return s
}

fun downU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in a downTo a - n) s = s * 31u + i
    return s
}

fun revU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in (a..a + n).reversed()) s = s * 31u + i
    return s
}

fun revDownU(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in (a downTo a - n).reversed()) s = s * 31u + i
    return s
}

fun countToU(a: UInt, b: UInt, n: Int): Int {
    var c = 0
    var k = 0
    for (i in a..b) {
        if (k >= n) break
        c++
        k++
    }
    return c
}

fun toL(a: ULong, n: ULong): ULong {
    var s = 0uL
    for (i in a..a + n) s += i
    return s
}

fun untilL(a: ULong, n: ULong): ULong {
    var s = 0uL
    for (i in a until a + n) s += i
    return s
}

fun downL(a: ULong, n: ULong): ULong {
    var s = 0uL
    for (i in a downTo a - n) s = s * 31uL + i
    return s
}

fun revL(a: ULong, n: ULong): ULong {
    var s = 0uL
    for (i in (a..a + n).reversed()) s = s * 31uL + i
    return s
}

fun revDownL(a: ULong, n: ULong): ULong {
    var s = 0uL
    for (i in (a downTo a - n).reversed()) s = s * 31uL + i
    return s
}

fun toB(a: UByte, n: UByte): UInt {
    var s = 0u
    for (i in a..(a + n).toUByte()) s += i
    return s
}

fun untilB(a: UByte, b: UByte): UInt {
    var s = 0u
    for (i in a until b) s += i
    return s
}

fun downB(a: UByte, b: UByte): UInt {
    var s = 0u
    for (i in a downTo b) s = s * 31u + i
    return s
}

fun toS(a: UShort, b: UShort): UInt {
    var s = 0u
    for (i in a..b) s += 1u
    return s
}

fun downS(a: UShort, b: UShort): UInt {
    var s = 0u
    for (i in a downTo b) s += 1u
    return s
}

fun revS(a: UShort, b: UShort): UInt {
    var s = 0u
    for (i in (a..b).reversed()) s = s * 31u + i
    return s
}

fun typed(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i: UInt in a..a + n) s += i
    return s
}

fun literals(): UInt {
    var s = 0u
    for (i in 4294967290u..4294967295u) s += 1u
    for (i in 5u downTo 1u) s += i
    for (i in 0u until 4u) s += i
    return s
}

fun breaks(a: UInt, n: UInt): UInt {
    var s = 0u
    for (i in a..a + n) {
        if (i % 7u == 0u) break
        if (i % 2u == 0u) continue
        s += i
    }
    return s
}

fun nested(a: UInt, n: UInt): UInt {
    var s = 0u
    outer@ for (i in a..a + n) {
        for (j in 0u..3u) {
            if (j == 2u) continue@outer
            s += i + j
        }
    }
    return s
}

fun whileCount(a: UInt, n: Int): Int {
    var c = 0
    var x = a
    var k = 0
    while (x >= a && k < n) {
        x += 1u
        c++
        k++
    }
    return c
}

fun repeated(n: Int): UInt {
    var s = 0u
    repeat(n) { s += 3000000000u }
    return s
}
