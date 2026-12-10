// achates-fixture
// source: pitfall
// feature: PitShortCast
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast

package pitfall

// Twin of the Java file; `40000.toShort()` is the cast and kotlinc folds the constant ones.
fun const40000(): Int = 40000.toShort().toInt()

fun constFFFF(): Int = 0xffff.toShort().toInt()

fun const32768(): Int = 32768.toShort().toInt()

fun const65536(): Int = 65536.toShort().toInt()

fun fromInt(x: Int): Int = x.toShort().toInt()

fun fromIntRet(x: Int): Short = x.toShort()

fun roundTrips(x: Int): Boolean = x.toShort().toInt() == x

fun fromLong(v: Long): Int = v.toShort().toInt()

fun fromByte(b: Byte): Int = b.toShort().toInt()

fun fromChar(c: Char): Int = c.code.toShort().toInt()

fun product(a: Short, b: Short): Int = (a * b).toShort().toInt()

fun productWide(a: Short, b: Short): Int = a * b
