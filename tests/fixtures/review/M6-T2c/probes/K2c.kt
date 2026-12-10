// Reviewer probe for M6-T2c, round 1 (docs/reviews/M6-T2c.md). No fixture marker: run.sh compiles it with the install's kotlinc,
// lifts every method with `achates extract --compiler kotlinc --closure` and pins each verdict and flag (expected/verdicts.txt).
// KU5: before v4 the J part links (UInt/ULong comparison, same-width division and remainder, equality, conversions to signed types,
// constants, explicit Java calls); a K call stays UNKNOWN_EXTERNAL at its call. KU4: the flags of each boundary.
package review2c

// Kotlin callers of KU2's J rows (helper program for review/M6-T2c, no fixture marker). KU5: J only before v4.
fun divU(a: UInt, b: UInt): UInt = a / b
fun remU(a: UInt, b: UInt): UInt = a % b
fun fdivU(a: UInt, b: UInt): UInt = a.floorDiv(b)
fun modU(a: UInt, b: UInt): UInt = a.mod(b)
fun divUL(a: ULong, b: ULong): ULong = a / b
fun remUL(a: ULong, b: ULong): ULong = a % b
fun fdivUL(a: ULong, b: ULong): ULong = a.floorDiv(b)
fun modUL(a: ULong, b: ULong): ULong = a.mod(b)
fun ltU(a: UInt, b: UInt): Boolean = a < b
fun geUL(a: ULong, b: ULong): Boolean = a >= b
fun cmpU(a: UInt, b: UInt): Int = a.compareTo(b)
fun cmpUL(a: ULong, b: ULong): Int = a.compareTo(b)
fun eqU(a: UInt, b: UInt): Boolean = a == b
fun toIntU(a: UInt): Int = a.toInt()
fun toLongU(a: UInt): Long = a.toLong()
fun toLongUL(a: ULong): Long = a.toLong()
fun maxU(): UInt = UInt.MAX_VALUE
fun minUL(): ULong = ULong.MIN_VALUE
fun divConst(a: UInt): UInt = a / 3u
fun remConstL(a: ULong): ULong = a % 10uL
fun javaWiden(a: Int): Long = java.lang.Integer.toUnsignedLong(a)
fun javaDiv(a: Int, b: Int): Int = java.lang.Integer.divideUnsigned(a, b)
fun javaCmpL(a: Long, b: Long): Int = java.lang.Long.compareUnsigned(a, b)
fun loopDiv(a: UInt, d: UInt): Int { var x = a; var n = 0; while (x > 0u && n < 40) { x /= d; n++ }; return n }
fun whenU(a: UInt, b: UInt): Int = when { a < b -> -1; a > b -> 1; else -> 0 }
fun digits(a: ULong): Int { var x = a; var n = 1; while (x >= 10uL) { x /= 10uL; n++ }; return n }
fun UInt.halfOf(d: UInt): UInt = this / d
fun ULong.isAbove(d: ULong): Boolean = this > d
fun signedOf(a: UInt, b: UInt): Int = (a / b).toInt() + (a % b).toInt()
fun mixedSigned(a: UInt, s: Int): Int = (a / 2u).toInt() / (if (s == 0) 1 else s)
fun arr(a: IntArray, d: UInt): UInt = a[0].toUInt() / d

class Box2c(var u: UInt = 0u, var w: ULong = 0uL)
fun boxDiv(b: Box2c, d: UInt): UInt = b.u / d
fun boxSet(b: Box2c, d: ULong) { b.w = b.w % d }

// K constructs: stay UNKNOWN_EXTERNAL at their K call (KU5)
fun narrowCmp(a: UByte, b: UByte): Boolean = a < b
fun crossDiv(a: UInt, b: ULong): ULong = a / b
fun addU(a: UInt, b: UInt): UInt = a + b
fun convU(a: Int): UInt = a.toUInt()
fun rangeU(a: UInt): Boolean = a in 1u..9u
fun shortDiv(a: UShort, b: UShort): UInt = a / b
fun widenUL(a: UInt): ULong = a.toULong()
