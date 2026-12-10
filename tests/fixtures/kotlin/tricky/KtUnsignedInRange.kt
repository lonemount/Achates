// achates-fixture
// source: tricky-source
// feature: KtUnsignedInRange
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-range
// method: inU-*(III)Z
// method: notInU-*(III)Z
// method: inUntilU-*(III)Z
// method: inLtU-*(III)Z
// method: notInUntilU-*(III)Z
// method: inL-*(JJJ)Z
// method: notInL-*(JJJ)Z
// method: inUntilL-*(JJJ)Z
// method: inLtL-*(JJJ)Z
// method: inB-*(BBB)Z
// method: inUntilB-*(BBB)Z
// method: inLtS-*(SSS)Z
// method: inS-*(SSS)Z
// method: notInS-*(SSS)Z
// method: lit-*(I)Z
// method: litL-*(J)Z
// method: litUntil-*(B)Z
// method: byteInUint-*(BII)Z
// method: shortInUint-*(SII)Z
// method: uintInUlong-*(IJJ)Z
// method: byteInUlong-*(BJJ)Z
// method: shortInUbyteRange-*(SBB)Z
// method: uintInUbyteRange-*(IBB)Z
// method: ulongInUintRange-*(JII)Z
// method: whenArms-*(I)I
// method: whenArmsL-*(J)I
// method: whenArmsB-*(B)I
// method: whenNoSubject-*(III)I
// method: negated-*(III)Z
// method: saved-*(III)I
// method: inWhile-*(III)I
// bound: n in -3..64
// method: labelled-*(IIII)I
// bound: n in -3..64

package tricky

// Tests of an unsigned range written in place (decision "M6-T2a-r2", docs/ir-spec.md 7.2, KU1): `x in a..b`, `x !in a..b`, `a until b`,
// `a..<b`, as a Boolean expression, as a `when` arm (`in r`, `!in r`, with and without a subject), negated, saved in a Boolean, in the
// condition of a `while` and of an `if`, for `UInt`, `ULong`, `UByte`, `UShort` and for every pair of widths of `x` and the bounds
// that kotlinc 2.4.20 accepts (`byteInUint`, `uintInUlong`, `ulongInUintRange`, ...). kotlinc compiles the test to two comparisons: `UnsignedKt.uintCompare(II)I` /
// `ulongCompare(JJ)I` on the operands, widened for a narrow or mixed pair by `iand 255`, `iand 65535`, `i2l; land 4294967295` and the
// identity constructors (`UInt.constructor-impl`, `ULong.constructor-impl`). Those calls are K rows of the table, so each method is
// ACCEPT now that the standard library's rows are active (KU2, M6-T2f). The range is never built: the text's grammar ("a test `x in r`,
// `x !in r`, or a `when` arm `in r` or `!in r`, with `r` written there as `a..b`, `a..<b` or `a until b`") is exactly these shapes. The
// model must agree on values with the high bit set, where a signed test differs, and on empty ranges (a > b).

fun inU(x: UInt, a: UInt, b: UInt): Boolean = x in a..b

fun notInU(x: UInt, a: UInt, b: UInt): Boolean = x !in a..b

fun inUntilU(x: UInt, a: UInt, b: UInt): Boolean = x in a until b

fun inLtU(x: UInt, a: UInt, b: UInt): Boolean = x in a..<b

fun notInUntilU(x: UInt, a: UInt, b: UInt): Boolean = x !in a until b

fun inL(x: ULong, a: ULong, b: ULong): Boolean = x in a..b

fun notInL(x: ULong, a: ULong, b: ULong): Boolean = x !in a..b

fun inUntilL(x: ULong, a: ULong, b: ULong): Boolean = x in a until b

fun inLtL(x: ULong, a: ULong, b: ULong): Boolean = x in a..<b

fun inB(x: UByte, a: UByte, b: UByte): Boolean = x in a..b

fun inUntilB(x: UByte, a: UByte, b: UByte): Boolean = x in a until b

fun inLtS(x: UShort, a: UShort, b: UShort): Boolean = x in a..<b

fun inS(x: UShort, a: UShort, b: UShort): Boolean = x in a..b

fun notInS(x: UShort, a: UShort, b: UShort): Boolean = x !in a..b

fun lit(x: UInt): Boolean = x in 10u..20u

fun litL(x: ULong): Boolean = x in 9223372036854775808uL..18446744073709551615uL

fun litUntil(x: UByte): Boolean = x in 100u.toUByte() until 200u.toUByte()

fun byteInUint(x: UByte, a: UInt, b: UInt): Boolean = x in a..b

fun shortInUint(x: UShort, a: UInt, b: UInt): Boolean = x in a..b

fun uintInUlong(x: UInt, a: ULong, b: ULong): Boolean = x in a..b

fun byteInUlong(x: UByte, a: ULong, b: ULong): Boolean = x in a..b

fun shortInUbyteRange(x: UShort, a: UByte, b: UByte): Boolean = x in a..b

fun uintInUbyteRange(x: UInt, a: UByte, b: UByte): Boolean = x in a..b

fun ulongInUintRange(x: ULong, a: UInt, b: UInt): Boolean = x in a..b

fun whenArms(x: UInt): Int = when (x) {
    in 0u..9u -> 1
    in 10u..<20u -> 2
    !in 100u..200u -> 3
    else -> 4
}

fun whenArmsL(x: ULong): Int = when (x) {
    in 0uL..9uL -> 1
    in 10uL until 20uL -> 2
    !in 100uL..200uL -> 3
    else -> 4
}

fun whenArmsB(x: UByte): Int = when (x) {
    in 0u.toUByte()..9u.toUByte() -> 1
    !in 100u.toUByte()..200u.toUByte() -> 2
    else -> 3
}

fun whenNoSubject(x: UInt, a: UInt, b: UInt): Int = when {
    x in a..b -> 1
    x !in a until b -> 2
    else -> 3
}

fun negated(x: UInt, a: UInt, b: UInt): Boolean = !(x in a..b)

fun saved(x: UInt, a: UInt, b: UInt): Int {
    val t = x in a..b
    return if (t) 1 else 0
}

fun inWhile(a: UInt, b: UInt, n: Int): Int {
    var c = 0
    var i = 0
    while (a + i.toUInt() in a..b && i < n) {
        c++
        i++
    }
    return c
}

fun labelled(x: UInt, a: UInt, b: UInt, n: Int): Int {
    var c = 0
    loop@ for (i in 0 until n) {
        if (x + i.toUInt() in a..b) continue@loop
        c++
    }
    return c
}
