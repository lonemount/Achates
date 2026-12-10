// Reviewer probe for M6-T2c, round 1: declarations around J calls (@JvmName, a value class over UInt, a member extension, a
// companion's and an object's @JvmStatic, a typealias, an inline function, an unsigned return only). No fixture marker; see K2c.kt.
package review2c

// Declaration shapes around J calls (helper program for review/M6-T2c, no fixture marker).
@JvmName("divPlain") fun divNamed(a: UInt, b: UInt): UInt = a / b
@JvmInline value class Meters(val v: UInt)
fun Meters.halfOf(d: UInt): UInt = v / d
fun metersCmp(m: Meters, n: Meters): Int = m.v.compareTo(n.v)
class Holder2c {
    fun UInt.memberRem(d: UInt): UInt = this % d
    fun callMember(a: UInt, d: UInt): UInt = a.memberRem(d)
    companion object {
        @JvmStatic fun cdiv(a: ULong, b: ULong): ULong = a / b
    }
}
object Obj2c {
    @JvmStatic fun odiv(a: UInt, b: UInt): UInt = a / b
    fun orem(a: ULong, b: ULong): ULong = a % b
}
typealias Word2c = ULong
fun aliasCmp(a: Word2c, b: Word2c): Boolean = a < b
inline fun inl(a: UInt, b: UInt): UInt = a % b
fun useInl(a: UInt, b: UInt): UInt = inl(a, b)
fun retOnly(a: Int, b: Int): UInt = (a.toUInt() / b.toUInt())
