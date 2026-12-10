// achates-fixture
// source: pitfall
// feature: PitByteCast
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:signed-bytes

package pitfall

// Twin of the Java file; `200.toByte()` is the same cast (kotlinc folds the constant ones).
fun const200(): Int = 200.toByte().toInt()

fun constFF(): Int = 0xff.toByte().toInt()

fun const256(): Int = 256.toByte().toInt()

fun const128(): Int = 128.toByte().toInt()

fun constMinus129(): Int = (-129).toByte().toInt()

fun fromInt(x: Int): Int = x.toByte().toInt()

fun fromIntRet(x: Int): Byte = x.toByte()

fun roundTrips(x: Int): Boolean = x.toByte().toInt() == x

fun signOfLowByte(x: Int): Int = if (x.toByte() < 0) -1 else 1

fun fromLong(v: Long): Int = v.toByte().toInt()

fun widenAgain(x: Int): Int {
    val b = x.toByte()
    return b + 1000
}
