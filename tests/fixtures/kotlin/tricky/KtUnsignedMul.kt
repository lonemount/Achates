// achates-fixture
// source: tricky-source
// feature: KtUnsignedMul
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-arith
// method: mulU-*(II)I
// method: mulL-*(JJ)J
// method: mulB-*(BB)I
// method: mulBB-*(BB)B
// method: mulS-*(SS)I
// method: mulSS-*(SS)S
// method: squareU-*(I)I
// method: squareL-*(J)J
// method: mulConst-*(I)I
// method: mulLongConst-*(J)J
// method: mulWiden-*(II)J
// method: mulHigh-*(II)I
// method: mulMix-*(JI)J
// method: mulAdd-*(III)I
// method: factorial(I)I
// bound: n in -3..70
// method: powL-*(JI)J
// bound: n in -3..70

package tricky

// `UInt`/`ULong` multiplication wraps modulo 2^w: `imul`/`lmul` and then the identity constructor (`UInt.constructor-impl(I)I`,
// `ULong.constructor-impl(J)J`). `UByte * UByte` and `UShort * UShort` are widened to `UInt` first (`iand 255`/`iand 65535`, the constructor), and
// a narrow result is `i2b`/`i2s` and `UByte.constructor-impl(B)B`/`UShort...(S)S`. `mulWiden` and `mulHigh` widen to `ULong` with the
// `i2l; ldc2_w 4294967295; land` of an unsigned conversion, so the product of two 32-bit values does not wrap, and `mulHigh` takes its high
// half with `lushr` (`ULong.shr`) and narrows with `l2i`. Every call is one of the identity constructors of docs/ir-spec.md 7.2 (KU1), linked
// by KU2 and M6-T2f, so every method is ACCEPT, and the model must wrap exactly as the JVM does. `factorial` and `powL` repeat the
// product in a loop bounded by `n`.

fun mulU(a: UInt, b: UInt): UInt = a * b

fun mulL(a: ULong, b: ULong): ULong = a * b

fun mulB(a: UByte, b: UByte): UInt = a * b

fun mulBB(a: UByte, b: UByte): UByte = (a * b).toUByte()

fun mulS(a: UShort, b: UShort): UInt = a * b

fun mulSS(a: UShort, b: UShort): UShort = (a * b).toUShort()

fun squareU(a: UInt): UInt = a * a

fun squareL(a: ULong): ULong = a * a

fun mulConst(a: UInt): UInt = a * 4294967295u

fun mulLongConst(a: ULong): ULong = a * 18446744073709551615uL

fun mulWiden(a: UInt, b: UInt): ULong = a.toULong() * b.toULong()

fun mulHigh(a: UInt, b: UInt): UInt = ((a.toULong() * b.toULong()) shr 32).toUInt()

fun mulMix(a: ULong, b: UInt): ULong = a * b

fun mulAdd(a: UInt, b: UInt, c: UInt): UInt = a * b + c

fun factorial(n: Int): UInt {
    var r = 1u
    var i = 2
    while (i <= n) {
        r *= i.toUInt()
        i++
    }
    return r
}

fun powL(a: ULong, n: Int): ULong {
    var r = 1uL
    var i = 0
    while (i < n) {
        r *= a
        i++
    }
    return r
}
