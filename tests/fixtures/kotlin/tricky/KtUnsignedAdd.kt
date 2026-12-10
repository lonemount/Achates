// achates-fixture
// source: tricky-source
// feature: KtUnsignedAdd
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-arith
// method: addU-*(II)I
// method: subU-*(II)I
// method: addL-*(JJ)J
// method: subL-*(JJ)J
// method: incU-*(I)I
// method: decU-*(I)I
// method: incL-*(J)J
// method: decL-*(J)J
// method: addB-*(BB)I
// method: addBB-*(BB)B
// method: addS-*(SS)I
// method: addSS-*(SS)S
// method: subBB-*(BB)B
// method: mixU-*(IB)I
// method: mixL-*(JI)J
// method: negU-*(I)I
// method: maxPlusOne()I
// method: minMinusOne()J
// method: addConst-*(I)I
// method: addLongConst-*(J)J
// method: sumTo(I)I
// bound: n in -3..64
// method: sumToL(I)J
// bound: n in -3..64

package tricky

// `UInt`, `ULong`, `UByte` and `UShort` addition and subtraction wrap modulo 2^w. kotlinc compiles the operator on the underlying bits: `iadd`/`isub`
// (`ladd`/`lsub`) and then the identity constructor `UInt.constructor-impl(I)I` (`ULong.constructor-impl(J)J`); `UByte` and `UShort` operands are
// widened with `iand 255`/`iand 65535` and a result of the narrow type is `i2b`/`i2s` and then `UByte.constructor-impl(B)B` (`UShort...(S)S`).
// The parameters and results carry the `unsigned` flag (docs/ir-spec.md 6a), which changes the reading of the bits and the input builder's edge
// values (0, 1, 2^31, 2^32-1, 2^63, 2^64-1 ...) and no operation. The only calls are the four identity constructors, which are rows of the
// table of docs/ir-spec.md 7.2 (KU1), linked now that the standard library's rows are active (KU2, M6-T2f); a `UByte`/`UShort` constructor's
// argument is the `i2b`/`i2s` result, in range by 3.2.3. So every method is ACCEPT, and the model must wrap exactly as the JVM does: no
// exception can occur. `sumTo` and `sumToL` repeat the addition in a loop bounded by `n`; the constants (4000000000u, 2^63-1) are
// folded by kotlinc to the same bits.

fun addU(a: UInt, b: UInt): UInt = a + b

fun subU(a: UInt, b: UInt): UInt = a - b

fun addL(a: ULong, b: ULong): ULong = a + b

fun subL(a: ULong, b: ULong): ULong = a - b

fun incU(a: UInt): UInt = a + 1u

fun decU(a: UInt): UInt = a - 1u

fun incL(a: ULong): ULong = a + 1uL

fun decL(a: ULong): ULong = a - 1uL

fun addB(a: UByte, b: UByte): UInt = a + b

fun addBB(a: UByte, b: UByte): UByte = (a + b).toUByte()

fun addS(a: UShort, b: UShort): UInt = a + b

fun addSS(a: UShort, b: UShort): UShort = (a + b).toUShort()

fun subBB(a: UByte, b: UByte): UByte = (a - b).toUByte()

fun mixU(a: UInt, b: UByte): UInt = a + b

fun mixL(a: ULong, b: UInt): ULong = a + b

fun negU(a: UInt): UInt = 0u - a

fun maxPlusOne(): UInt = UInt.MAX_VALUE + 1u

fun minMinusOne(): ULong = ULong.MIN_VALUE - 1uL

fun addConst(a: UInt): UInt = a + 4294967295u

fun addLongConst(a: ULong): ULong = a + 18446744073709551615uL

fun sumTo(n: Int): UInt {
    var s = 0u
    var i = 0
    while (i < n) {
        s += 4000000000u
        i++
    }
    return s
}

fun sumToL(n: Int): ULong {
    var s = 0uL
    var i = 0
    while (i < n) {
        s += 9223372036854775807uL
        i++
    }
    return s
}
