// achates-fixture
// source: tricky-source
// feature: KtUnsignedCompare
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-compare
// method: ltU-*(II)Z
// method: leU-*(II)Z
// method: gtU-*(II)Z
// method: geU-*(II)Z
// method: eqU-*(II)Z
// method: neU-*(II)Z
// method: ltL-*(JJ)Z
// method: leL-*(JJ)Z
// method: gtL-*(JJ)Z
// method: geL-*(JJ)Z
// method: eqL-*(JJ)Z
// method: ltB-*(BB)Z
// method: geB-*(BB)Z
// method: ltS-*(SS)Z
// method: gtS-*(SS)Z
// method: cmpU-*(II)I
// method: cmpL-*(JJ)I
// method: cmpB-*(BB)I
// method: cmpS-*(SS)I
// method: cmpMix-*(IB)I
// method: cmpWide-*(JI)I
// method: ltMix-*(IS)Z
// method: signBoundary-*(I)Z
// method: signBoundaryL-*(J)Z
// method: isMax-*(I)Z
// method: three-*(II)I
// method: minU-*(II)I
// method: maxL-*(JJ)J
// method: ordered-*(III)Z
// method: countBelow-*(II)I
// bound: n in -3..64

package tricky

// Unsigned order across the sign boundary. `UInt`/`ULong` `<`, `<=`, `>`, `>=` and `compareTo` are `Integer.compareUnsigned`/`Long.compareUnsigned`
// followed by an `if` on the result (J rows of docs/ir-spec.md 7.2, "Returns the 32-bit -1, 0 or 1 according as u_w(x) is less than, equal
// to or greater than u_w(y)"); `==` and `!=` are `if_icmpeq`/`lcmp` on the bits, with no call. `UByte` and `UShort` operands are masked
// (`iand 255`/`iand 65535`) and compared with `Intrinsics.compare(II)I`, a signed comparison of two non-negative ints (a K row, KU1); a
// `UInt` against a `UByte`/`UShort` (`cmpMix`, `ltMix`) widens the narrow side with the `UInt` constructor, and a `ULong` against a `UInt`
// (`cmpWide`) with `land 4294967295` and the `ULong` constructor, then use the J rows. Every call is a J row or a K row, so each method is
// ACCEPT, and the model must give the unsigned order on values that a signed comparison reverses (`signBoundary`, `signBoundaryL`: above
// 2^31-1 and 2^63-1 as bits, negative as signed). `countBelow` compares a loop counter with `a`.

fun ltU(a: UInt, b: UInt): Boolean = a < b

fun leU(a: UInt, b: UInt): Boolean = a <= b

fun gtU(a: UInt, b: UInt): Boolean = a > b

fun geU(a: UInt, b: UInt): Boolean = a >= b

fun eqU(a: UInt, b: UInt): Boolean = a == b

fun neU(a: UInt, b: UInt): Boolean = a != b

fun ltL(a: ULong, b: ULong): Boolean = a < b

fun leL(a: ULong, b: ULong): Boolean = a <= b

fun gtL(a: ULong, b: ULong): Boolean = a > b

fun geL(a: ULong, b: ULong): Boolean = a >= b

fun eqL(a: ULong, b: ULong): Boolean = a == b

fun ltB(a: UByte, b: UByte): Boolean = a < b

fun geB(a: UByte, b: UByte): Boolean = a >= b

fun ltS(a: UShort, b: UShort): Boolean = a < b

fun gtS(a: UShort, b: UShort): Boolean = a > b

fun cmpU(a: UInt, b: UInt): Int = a.compareTo(b)

fun cmpL(a: ULong, b: ULong): Int = a.compareTo(b)

fun cmpB(a: UByte, b: UByte): Int = a.compareTo(b)

fun cmpS(a: UShort, b: UShort): Int = a.compareTo(b)

fun cmpMix(a: UInt, b: UByte): Int = a.compareTo(b)

fun cmpWide(a: ULong, b: UInt): Int = a.compareTo(b)

fun ltMix(a: UInt, b: UShort): Boolean = a < b

fun signBoundary(a: UInt): Boolean = a > 2147483647u

fun signBoundaryL(a: ULong): Boolean = a > 9223372036854775807uL

fun isMax(a: UInt): Boolean = a == UInt.MAX_VALUE

fun three(a: UInt, b: UInt): Int = if (a < b) -1 else if (a == b) 0 else 1

fun minU(a: UInt, b: UInt): UInt = if (a < b) a else b

fun maxL(a: ULong, b: ULong): ULong = if (a > b) a else b

fun ordered(a: UInt, b: UInt, c: UInt): Boolean = a <= b && b <= c

fun countBelow(a: UInt, n: Int): Int {
    var c = 0
    var i = 0
    while (i < n) {
        if (i.toUInt() < a) c++
        i++
    }
    return c
}
