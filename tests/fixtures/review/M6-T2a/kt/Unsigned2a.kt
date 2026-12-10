// Reviewer probe for M6-T2a, step 0 (plan/M6-tasks.md, "Task 2: the design", KU1 to KU4): every unsigned construct of the
// test-writer list, the conversions among the four widths and the signed types, and the forms around them (ranges, loops,
// arrays, a typealias, a value class, a companion, fields, a nullable box, generics, defaults, text). Compiled by
// tools/Rows2a.java with the pinned kotlinc and the fixture flags; not a fixture (no marker).
package review

// arithmetic with wraparound
fun addI(a: UInt, b: UInt): UInt = a + b
fun subI(a: UInt, b: UInt): UInt = a - b
fun mulI(a: UInt, b: UInt): UInt = a * b
fun divI(a: UInt, b: UInt): UInt = a / b
fun remI(a: UInt, b: UInt): UInt = a % b
fun fdivI(a: UInt, b: UInt): UInt = a.floorDiv(b)
fun modI(a: UInt, b: UInt): UInt = a.mod(b)
fun incI(a: UInt): UInt { var x = a; x++; return x }
fun decI(a: UInt): UInt { var x = a; x--; return x }
fun addL(a: ULong, b: ULong): ULong = a + b
fun subL(a: ULong, b: ULong): ULong = a - b
fun mulL(a: ULong, b: ULong): ULong = a * b
fun divL(a: ULong, b: ULong): ULong = a / b
fun remL(a: ULong, b: ULong): ULong = a % b
fun fdivL(a: ULong, b: ULong): ULong = a.floorDiv(b)
fun modL(a: ULong, b: ULong): ULong = a.mod(b)
fun addB(a: UByte, b: UByte): UInt = a + b
fun subB(a: UByte, b: UByte): UInt = a - b
fun mulB(a: UByte, b: UByte): UInt = a * b
fun divB(a: UByte, b: UByte): UInt = a / b
fun remB(a: UByte, b: UByte): UInt = a % b
fun modB(a: UByte, b: UByte): UByte = a.mod(b)
fun fdivB(a: UByte, b: UByte): UInt = a.floorDiv(b)
fun addS(a: UShort, b: UShort): UInt = a + b
fun divS(a: UShort, b: UShort): UInt = a / b
fun remS(a: UShort, b: UShort): UInt = a % b
fun modS(a: UShort, b: UShort): UShort = a.mod(b)
fun modIB(a: UInt, b: UByte): UByte = a.mod(b)
fun modLS(a: ULong, b: UShort): UShort = a.mod(b)
fun addIB(a: UInt, b: UByte): UInt = a + b
fun addBI(a: UByte, b: UInt): UInt = a + b
fun addIL(a: UInt, b: ULong): ULong = a + b
fun divBL(a: UByte, b: ULong): ULong = a / b
fun divLB(a: ULong, b: UByte): ULong = a / b
fun divIL(a: UInt, b: ULong): ULong = a / b
fun remLI(a: ULong, b: UInt): ULong = a % b
fun divIB(a: UInt, b: UByte): UInt = a / b
fun divSB(a: UShort, b: UByte): UInt = a / b

// comparisons
fun ltI(a: UInt, b: UInt): Boolean = a < b
fun leI(a: UInt, b: UInt): Boolean = a <= b
fun gtI(a: UInt, b: UInt): Boolean = a > b
fun geI(a: UInt, b: UInt): Boolean = a >= b
fun eqI(a: UInt, b: UInt): Boolean = a == b
fun neI(a: UInt, b: UInt): Boolean = a != b
fun cmpI(a: UInt, b: UInt): Int = a.compareTo(b)
fun ltL(a: ULong, b: ULong): Boolean = a < b
fun eqL(a: ULong, b: ULong): Boolean = a == b
fun cmpL(a: ULong, b: ULong): Int = a.compareTo(b)
fun ltB(a: UByte, b: UByte): Boolean = a < b
fun cmpB(a: UByte, b: UByte): Int = a.compareTo(b)
fun eqB(a: UByte, b: UByte): Boolean = a == b
fun ltS(a: UShort, b: UShort): Boolean = a < b
fun cmpS(a: UShort, b: UShort): Int = a.compareTo(b)
fun ltIB(a: UInt, b: UByte): Boolean = a < b
fun ltBI(a: UByte, b: UInt): Boolean = a < b
fun ltIL(a: UInt, b: ULong): Boolean = a < b
fun ltLI(a: ULong, b: UInt): Boolean = a < b
fun ltBS(a: UByte, b: UShort): Boolean = a < b
fun ltLB(a: ULong, b: UByte): Boolean = a < b
fun cmpIL(a: UInt, b: ULong): Int = a.compareTo(b)
fun cmpBS(a: UByte, b: UShort): Int = a.compareTo(b)
fun maxI(a: UInt, b: UInt): UInt = maxOf(a, b)
fun minL(a: ULong, b: ULong): ULong = minOf(a, b)
fun coerce(a: UInt): UInt = a.coerceAtLeast(5u)
fun coerceIn(a: ULong): ULong = a.coerceIn(1uL, 9uL)

// conversions
fun b2s(a: UByte): UShort = a.toUShort()
fun b2i(a: UByte): UInt = a.toUInt()
fun b2l(a: UByte): ULong = a.toULong()
fun b2B(a: UByte): Byte = a.toByte()
fun b2S(a: UByte): Short = a.toShort()
fun b2I(a: UByte): Int = a.toInt()
fun b2L(a: UByte): Long = a.toLong()
fun s2b(a: UShort): UByte = a.toUByte()
fun s2i(a: UShort): UInt = a.toUInt()
fun s2l(a: UShort): ULong = a.toULong()
fun s2B(a: UShort): Byte = a.toByte()
fun s2S(a: UShort): Short = a.toShort()
fun s2I(a: UShort): Int = a.toInt()
fun s2L(a: UShort): Long = a.toLong()
fun i2b(a: UInt): UByte = a.toUByte()
fun i2s(a: UInt): UShort = a.toUShort()
fun i2l(a: UInt): ULong = a.toULong()
fun i2B(a: UInt): Byte = a.toByte()
fun i2S(a: UInt): Short = a.toShort()
fun i2I(a: UInt): Int = a.toInt()
fun i2L(a: UInt): Long = a.toLong()
fun l2b(a: ULong): UByte = a.toUByte()
fun l2s(a: ULong): UShort = a.toUShort()
fun l2i(a: ULong): UInt = a.toUInt()
fun l2B(a: ULong): Byte = a.toByte()
fun l2S(a: ULong): Short = a.toShort()
fun l2I(a: ULong): Int = a.toInt()
fun l2L(a: ULong): Long = a.toLong()
fun B2b(a: Byte): UByte = a.toUByte()
fun B2s(a: Byte): UShort = a.toUShort()
fun B2i(a: Byte): UInt = a.toUInt()
fun B2l(a: Byte): ULong = a.toULong()
fun S2b(a: Short): UByte = a.toUByte()
fun S2s(a: Short): UShort = a.toUShort()
fun S2i(a: Short): UInt = a.toUInt()
fun S2l(a: Short): ULong = a.toULong()
fun I2b(a: Int): UByte = a.toUByte()
fun I2s(a: Int): UShort = a.toUShort()
fun I2i(a: Int): UInt = a.toUInt()
fun I2l(a: Int): ULong = a.toULong()
fun L2b(a: Long): UByte = a.toUByte()
fun L2s(a: Long): UShort = a.toUShort()
fun L2i(a: Long): UInt = a.toUInt()
fun L2l(a: Long): ULong = a.toULong()
fun C2i(a: Char): UInt = a.code.toUInt()

// shifts
fun shlI(a: UInt, n: Int): UInt = a shl n
fun shrI(a: UInt, n: Int): UInt = a shr n
fun shlL(a: ULong, n: Int): ULong = a shl n
fun shrL(a: ULong, n: Int): ULong = a shr n

// bitwise
fun andI(a: UInt, b: UInt): UInt = a and b
fun orI(a: UInt, b: UInt): UInt = a or b
fun xorI(a: UInt, b: UInt): UInt = a xor b
fun invI(a: UInt): UInt = a.inv()
fun andL(a: ULong, b: ULong): ULong = a and b
fun orL(a: ULong, b: ULong): ULong = a or b
fun xorL(a: ULong, b: ULong): ULong = a xor b
fun invL(a: ULong): ULong = a.inv()
fun andB(a: UByte, b: UByte): UByte = a and b
fun orB(a: UByte, b: UByte): UByte = a or b
fun xorB(a: UByte, b: UByte): UByte = a xor b
fun invB(a: UByte): UByte = a.inv()
fun andS(a: UShort, b: UShort): UShort = a and b
fun invS(a: UShort): UShort = a.inv()

// literals and constants
fun maxC(): UInt = UInt.MAX_VALUE
fun minC(): UInt = UInt.MIN_VALUE
fun maxCL(): ULong = ULong.MAX_VALUE
fun litL(): ULong = 0xFFFF_FFFF_FFFF_FFFFuL
fun litB(): UByte = 255u
fun litS(): UShort = 65535u
fun maxB(): UByte = UByte.MAX_VALUE

// when, ranges, loops
fun whenI(a: UInt): Int = when (a) { 0u -> 0; 1u -> 1; UInt.MAX_VALUE -> 2; else -> 3 }
fun inR(a: UInt): Boolean = a in 1u..10u
fun inU(a: UInt): Boolean = a in 1u until 10u
fun inL(a: ULong): Boolean = a in 1uL..10uL
fun inB(a: UByte): Boolean = a in 1u..10u
fun loopU(n: UInt): UInt { var s = 0u; for (i in 0u until n) s += i; return s }
fun loopW(n: UInt): UInt { var s = 0u; var i = 0u; while (i < n) { s += i; i++ }; return s }
fun loopD(n: UInt): UInt { var s = 0u; for (i in n downTo 1u) s += i; return s }

// arrays
fun arrGet(a: UIntArray, i: Int): UInt = a[i]
fun arrSize(a: UIntArray): Int = a.size
fun arrSet(a: UIntArray, i: Int, v: UInt) { a[i] = v }
fun arrB(a: UByteArray, i: Int): UByte = a[i]
fun arrL(a: ULongArray, i: Int): ULong = a[i]
fun arrNew(n: Int): UIntArray = UIntArray(n)
fun arrSum(a: UByteArray): UInt { var s = 0u; for (x in a) s += x; return s }
fun arrIdx(a: UIntArray): UInt { var s = 0u; for (i in a.indices) s += a[i]; return s }
fun arrOf(): UIntArray = uintArrayOf(1u, 2u)

// typealias, value class, companion, field, nullable, generic
typealias Word = UInt
fun alias(a: Word): Word = a + 1u
@JvmInline value class Meters(val v: UInt)
fun wrap(m: Meters): UInt = m.v
fun unwrap(u: UInt): Meters = Meters(u)
class K { companion object { const val C: UInt = 7u; val D: UInt = 9u }; fun get(): UInt = C + D }
class F(val u: UInt, var b: UByte, val l: ULong, val s: UShort) { fun sum(): UInt = u + b; fun putB(x: UByte) { b = x } }
fun fieldRead(f: F): ULong = f.l + f.s
fun nul(a: UInt?): UInt = a ?: 0u
fun nulB(a: UByte?): Int = if (a == null) 0 else 1
fun <T> id(t: T): T = t
fun boxed(a: UInt): UInt = id(a)
fun lst(a: List<UInt>): UInt = a[0]

// return only, mangling
fun retOnly(a: Int): UInt = a.toUInt()
fun retB(a: Int): UByte = a.toUByte()
fun retL(a: Long): ULong = a.toULong()
fun noU(a: Int, b: Int): Int = (a.toUInt() / b.toUInt()).toInt()
fun noUL(a: Long, b: Long): Long = (a.toULong() % b.toULong()).toLong()
fun noUcmp(a: Int, b: Int): Boolean = a.toUInt() < b.toUInt()
fun noUB(a: Byte, b: Byte): Int = (a.toUByte() / b.toUByte()).toInt()

// text, identity, boxing
fun str(a: UInt): String = a.toString()
fun strR(a: ULong): String = a.toString(16)
fun eqAny(a: UInt, b: Any): Boolean = a == b
fun hc(a: UInt): Int = a.hashCode()
fun cmpIface(a: Comparable<UInt>, b: UInt): Int = a.compareTo(b)
fun parse(s: String): UInt = s.toUInt()

// stdlib bit helpers
fun bits(a: UInt): Int = a.countOneBits()
fun rot(a: UInt, n: Int): UInt = a.rotateLeft(n)
fun rotR(a: ULong, n: Int): ULong = a.rotateRight(n)
fun lead(a: ULong): Int = a.countLeadingZeroBits()
fun trail(a: UInt): Int = a.countTrailingZeroBits()
fun high(a: UInt): UInt = a.takeHighestOneBit()
fun low(a: ULong): ULong = a.takeLowestOneBit()

// default args
fun dflt(a: UInt, b: UInt = 1u): UInt = a + b
fun callDflt(a: UInt): UInt = dflt(a)

// floating
fun toD(a: UInt): Double = a.toDouble()
fun toF(a: ULong): Float = a.toFloat()
fun fromD(d: Double): UInt = d.toUInt()
fun fromDL(d: Double): ULong = d.toULong()

// misc
fun absDiff(a: UInt, b: UInt): UInt = if (a > b) a - b else b - a
fun sumArr(a: IntArray): UInt { var s = 0u; for (x in a) s += x.toUInt(); return s }
fun sh(a: UInt, b: UByte): UInt = a shl b.toInt()
fun negU(a: UInt): UInt = 0u - a
fun mulWrap(): UInt = UInt.MAX_VALUE * 2u
fun divZero(a: UInt): UInt = a / 0u
fun uIntCmpRaw(a: Int, b: Int): Int = Integer.compareUnsigned(a, b)
fun divRaw(a: Long, b: Long): Long = java.lang.Long.divideUnsigned(a, b)
fun toUL(a: Int): Long = Integer.toUnsignedLong(a)

// receivers, @JvmStatic, a getter-only property, a nullable receiver (metadata facts for KU4 and KN2)
fun UInt.twice(): UInt = this * 2u
fun F.ext(): UInt = u + 1u
fun IntArray?.len(): Int = this?.size ?: -1
class K2 { companion object { @JvmStatic fun sf(a: UInt): UInt = a + 1u; @JvmStatic val SV: UInt = 3u } }
class G { val x: UInt get() = 1u; var y: UInt = 0u; val z: UInt = 2u }
