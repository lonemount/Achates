// achates-fixture
// source: jvm-spec
// feature: TvKtUnsigned
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-kt-unsigned
// method: idU-*(I)I
// method: idL-*(J)J
// method: idB-*(B)B
// method: idS-*(S)S
// method: addU-*(II)I
// method: addL-*(JJ)J
// method: addB-*(BB)B
// method: ltU-*(II)Z
// method: ltL-*(JJ)Z
// method: divU-*(II)I
// method: remU-*(II)I
// method: divL-*(JJ)J
// method: remL-*(JJ)J
// method: widenU-*(I)J
// method: toIntU-*(I)I
// method: maxU-*(II)I
// method: byteToInt-*(B)I

package spec

// Kotlin (M12-F1): unsigned parameters and results at both ends of the width. The JVM sees I, J, B and S (the names carry a mangling
// suffix, so the selectors use the wildcard of docs/fixture-format.md section 4). Comparison, division and remainder go through the unsigned
// rows of docs/ir-spec.md 7.2 (KU1 to KU5): `Integer.compareUnsigned`, `divideUnsigned`, `remainderUnsigned`, and their `Long` forms. The
// generator's edge values include 0, 1, MAX (all bits set as an unsigned) and the signed MIN (the unsigned 2^31).
fun idU(a: UInt): UInt = a
fun idL(a: ULong): ULong = a
fun idB(a: UByte): UByte = a
fun idS(a: UShort): UShort = a
fun addU(a: UInt, b: UInt): UInt = a + b
fun addL(a: ULong, b: ULong): ULong = a + b
fun addB(a: UByte, b: UByte): UByte = (a + b).toUByte()
fun ltU(a: UInt, b: UInt): Boolean = a < b
fun ltL(a: ULong, b: ULong): Boolean = a < b
fun divU(a: UInt, b: UInt): UInt = a / b
fun remU(a: UInt, b: UInt): UInt = a % b
fun divL(a: ULong, b: ULong): ULong = a / b
fun remL(a: ULong, b: ULong): ULong = a % b
fun widenU(a: UInt): ULong = a.toULong()
fun toIntU(a: UInt): Int = a.toInt()
fun maxU(a: UInt, b: UInt): UInt = if (a > b) a else b
fun byteToInt(a: UByte): Int = a.toInt()
