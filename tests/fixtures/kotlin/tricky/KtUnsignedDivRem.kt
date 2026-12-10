// achates-fixture
// source: tricky-source
// feature: KtUnsignedDivRem
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:unsigned-divrem
// method: divU-*(II)I
// method: remU-*(II)I
// method: divL-*(JJ)J
// method: remL-*(JJ)J
// method: divB-*(BB)I
// method: remB-*(BB)I
// method: divS-*(SS)I
// method: remS-*(SS)I
// method: floorDivU-*(II)I
// method: modU-*(II)I
// method: floorDivL-*(JJ)J
// method: modL-*(JJ)J
// method: divMix-*(JI)J
// method: remMix-*(JI)J
// method: divByConst-*(I)I
// method: remByConst-*(J)J
// method: divByZero-*(I)I
// method: avg-*(II)I
// method: quotRem-*(II)I
// method: digits-*(I)I
// method: digitSumL-*(J)J

package tricky

// Unsigned `/` and `%` (and `floorDiv`/`mod`, which are the same operations for unsigned types) are calls of the JDK:
// `Integer.divideUnsigned`/`remainderUnsigned` for `UInt` (and for `UByte`/`UShort`, widened first to `UInt`) and
// `Long.divideUnsigned`/`remainderUnsigned` for `ULong` (a `UInt` divisor of a `ULong` is widened with `i2l; land 4294967295` and the `ULong`
// constructor). Those four calls are J rows of docs/ir-spec.md 7.2 (KU1): "Throws `java.lang.ArithmeticException` when `u_w(y) = 0`; otherwise
// returns `floor(u_w(x) / u_w(y))`" (the remainder is `u_w(x) mod u_w(y)`), and they do their own zero check, so no `check.divisor` precedes them.
// The model must give the exception on a zero divisor (`divByZero` always) and the exact quotient and remainder for dividends and divisors
// near 2^31, 2^32, 2^63 and 2^64, where a signed division would differ. All methods are ACCEPT (a J row is admitted since M6-T2c).
// `digits` and `digitSumL` loop on repeated division by 10, at most 10 and 20 times.

fun divU(a: UInt, b: UInt): UInt = a / b

fun remU(a: UInt, b: UInt): UInt = a % b

fun divL(a: ULong, b: ULong): ULong = a / b

fun remL(a: ULong, b: ULong): ULong = a % b

fun divB(a: UByte, b: UByte): UInt = a / b

fun remB(a: UByte, b: UByte): UInt = a % b

fun divS(a: UShort, b: UShort): UInt = a / b

fun remS(a: UShort, b: UShort): UInt = a % b

fun floorDivU(a: UInt, b: UInt): UInt = a.floorDiv(b)

fun modU(a: UInt, b: UInt): UInt = a.mod(b)

fun floorDivL(a: ULong, b: ULong): ULong = a.floorDiv(b)

fun modL(a: ULong, b: ULong): ULong = a.mod(b)

fun divMix(a: ULong, b: UInt): ULong = a / b

fun remMix(a: ULong, b: UInt): ULong = a % b

fun divByConst(a: UInt): UInt = a / 7u

fun remByConst(a: ULong): ULong = a % 1000000007uL

fun divByZero(a: UInt): UInt = a / 0u

fun avg(a: UInt, b: UInt): UInt = (a + b) / 2u

fun quotRem(a: UInt, b: UInt): UInt = a / b * b + a % b

fun digits(n: UInt): Int {
    var d = 0
    var x = n
    while (x != 0u) {
        x /= 10u
        d++
    }
    return d
}

fun digitSumL(n: ULong): ULong {
    var s = 0uL
    var x = n
    while (x != 0uL) {
        s += x % 10uL
        x /= 10uL
    }
    return s
}
