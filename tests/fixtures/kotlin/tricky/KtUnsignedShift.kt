// achates-fixture
// source: tricky-source
// feature: KtUnsignedShift
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-shift
// method: shlU-*(II)I
// method: shrU-*(II)I
// method: shlL-*(JI)J
// method: shrL-*(JI)J
// method: shlConst-*(I)I
// method: shrConst-*(I)I
// method: shlLongConst-*(J)J
// method: shrLongConst-*(J)J
// method: andU-*(II)I
// method: orU-*(II)I
// method: xorU-*(II)I
// method: invU-*(I)I
// method: andL-*(JJ)J
// method: xorL-*(JJ)J
// method: invL-*(J)J
// method: andB-*(BB)B
// method: orS-*(SS)S
// method: invB-*(B)B
// method: field-*(II)I
// method: setBit-*(II)I
// method: clearBit-*(JI)J
// method: countOnes-*(I)I
// method: countOnesL-*(J)I
// method: leading-*(I)I
// method: trailingL-*(J)I
// method: rotl-*(II)I
// method: rotrL-*(JI)J
// method: highest-*(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

package tricky

// `shl`/`shr` on `UInt` and `ULong` take an `Int` count, and `shr` is the *logical* right shift: `ishl`/`iushr` (`lshl`/`lushr`) and then the
// identity constructor. The count is masked by the JVM (5 bits for `UInt`, 6 for `ULong`), so `a shl 33` is `a shl 1` and `a shl 64` is
// `a` (docs/ir-spec.md section 1, shifts); kotlinc does not fold the mask (`shlConst`, `shrConst`, `shlLongConst`). `and`, `or`, `xor` and
// `inv` are `iand`/`ior`/`ixor` (and `ixor -1`), with a narrow result of `UByte`/`UShort` narrowed by `i2b`/`i2s` before its constructor
// (K rows of 7.2; the argument is in range by 3.2.3). `countOneBits`, `countLeadingZeroBits`, `countTrailingZeroBits` and
// `rotateLeft`/`rotateRight` call `Integer`/`Long` `bitCount`, `numberOfLeadingZeros`, `numberOfTrailingZeros`, `rotateLeft`, `rotateRight`,
// which are M5's rows of the table (7.2, E1), then the constructor for the rotations. All of them are ACCEPT.
// `highest` is `takeHighestOneBit`: kotlinc calls `Integer.highestOneBit(I)I`, which is no row of E1, and KU1 names `takeHighestOneBit` as
// outside the rows: REJECT `UNKNOWN_EXTERNAL`, evidence `none`.

fun shlU(a: UInt, n: Int): UInt = a shl n

fun shrU(a: UInt, n: Int): UInt = a shr n

fun shlL(a: ULong, n: Int): ULong = a shl n

fun shrL(a: ULong, n: Int): ULong = a shr n

fun shlConst(a: UInt): UInt = a shl 33

fun shrConst(a: UInt): UInt = a shr 32

fun shlLongConst(a: ULong): ULong = a shl 64

fun shrLongConst(a: ULong): ULong = a shr 63

fun andU(a: UInt, b: UInt): UInt = a and b

fun orU(a: UInt, b: UInt): UInt = a or b

fun xorU(a: UInt, b: UInt): UInt = a xor b

fun invU(a: UInt): UInt = a.inv()

fun andL(a: ULong, b: ULong): ULong = a and b

fun xorL(a: ULong, b: ULong): ULong = a xor b

fun invL(a: ULong): ULong = a.inv()

fun andB(a: UByte, b: UByte): UByte = a and b

fun orS(a: UShort, b: UShort): UShort = a or b

fun invB(a: UByte): UByte = a.inv()

fun field(a: UInt, n: Int): UInt = (a shr n) and 255u

fun setBit(a: UInt, n: Int): UInt = a or (1u shl n)

fun clearBit(a: ULong, n: Int): ULong = a and (1uL shl n).inv()

fun countOnes(a: UInt): Int = a.countOneBits()

fun countOnesL(a: ULong): Int = a.countOneBits()

fun leading(a: UInt): Int = a.countLeadingZeroBits()

fun trailingL(a: ULong): Int = a.countTrailingZeroBits()

fun rotl(a: UInt, n: Int): UInt = a.rotateLeft(n)

fun rotrL(a: ULong, n: Int): ULong = a.rotateRight(n)

fun highest(a: UInt): UInt = a.takeHighestOneBit()
