// achates-fixture
// source: tricky-source
// feature: KtUnsignedConv
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-conv
// method: u2l-*(I)J
// method: l2u-*(J)I
// method: u2i-*(I)I
// method: i2u(I)I
// method: u2long-*(I)J
// method: long2ul(J)J
// method: ul2long-*(J)J
// method: b2u-*(B)I
// method: s2u-*(S)I
// method: b2ul-*(B)J
// method: s2ul-*(S)J
// method: u2b-*(I)B
// method: u2s-*(I)S
// method: ul2b-*(J)B
// method: ul2s-*(J)S
// method: sb2ub(B)B
// method: ub2sb-*(B)B
// method: ss2us(S)S
// method: us2ss-*(S)S
// method: ub2i-*(B)I
// method: us2i-*(S)I
// method: i2ub(I)B
// method: i2us(I)S
// method: sb2u(B)I
// method: roundTrip(I)I
// method: widenNarrow-*(B)B
// method: signExtendVsZero(I)J
// method: literals()J
// method: toDouble-*(I)D
// verdict: REJECT
// reason: FLOAT, UNKNOWN_EXTERNAL
// evidence: none

package tricky

// Conversions among the unsigned types and the signed integers. Widening an unsigned value is zero extension (`iand 255`, `iand 65535`,
// `i2l; land 4294967295`, then the target's identity constructor); narrowing is `i2b`/`i2s`/`l2i` and the target's constructor
// (`UByte.constructor-impl(B)B` takes the in-range `i2b` result, 3.2.3; a `B`/`S` parameter reaches it through its boundary conversion);
// a conversion between an unsigned type and the signed type of the same width is the identity on the bits (`u2i`, `i2u`, `ub2sb`,
// `us2ss`, `sb2ub`, `ss2us`), and `Byte.toUInt()`/`Long.toULong()` keep the sign extension as bits (`sb2u`, `long2ul`).
// The calls are the four constructors of docs/ir-spec.md 7.2 (K rows), linked now that the standard library's rows are active, so
// every conversion is ACCEPT. `toDouble` is the exception: `UInt.toDouble()` is `UnsignedKt.uintToDouble(I)D`, which is no row, and its
// type is `double` (a `D` return and a `dreturn`), so it is REJECT with `FLOAT` (docs/ir-spec.md section 7, "Float and Double conversions
// are also outside" in KU1) and `UNKNOWN_EXTERNAL`; evidence `none` for both codes.

fun u2l(a: UInt): ULong = a.toULong()

fun l2u(a: ULong): UInt = a.toUInt()

fun u2i(a: UInt): Int = a.toInt()

fun i2u(a: Int): UInt = a.toUInt()

fun u2long(a: UInt): Long = a.toLong()

fun long2ul(a: Long): ULong = a.toULong()

fun ul2long(a: ULong): Long = a.toLong()

fun b2u(a: UByte): UInt = a.toUInt()

fun s2u(a: UShort): UInt = a.toUInt()

fun b2ul(a: UByte): ULong = a.toULong()

fun s2ul(a: UShort): ULong = a.toULong()

fun u2b(a: UInt): UByte = a.toUByte()

fun u2s(a: UInt): UShort = a.toUShort()

fun ul2b(a: ULong): UByte = a.toUByte()

fun ul2s(a: ULong): UShort = a.toUShort()

fun sb2ub(a: Byte): UByte = a.toUByte()

fun ub2sb(a: UByte): Byte = a.toByte()

fun ss2us(a: Short): UShort = a.toUShort()

fun us2ss(a: UShort): Short = a.toShort()

fun ub2i(a: UByte): Int = a.toInt()

fun us2i(a: UShort): Int = a.toInt()

fun i2ub(a: Int): UByte = a.toUByte()

fun i2us(a: Int): UShort = a.toUShort()

fun sb2u(a: Byte): UInt = a.toUInt()

fun roundTrip(a: Int): Int = a.toUInt().toULong().toUInt().toInt()

fun widenNarrow(a: UByte): UByte = a.toUInt().toULong().toUByte()

fun signExtendVsZero(a: Int): Long = a.toLong() - a.toUInt().toLong()

fun literals(): ULong = 255.toUByte().toULong() + 65535.toUShort().toULong() + 4294967295u.toULong()

fun toDouble(a: UInt): Double = a.toDouble()
