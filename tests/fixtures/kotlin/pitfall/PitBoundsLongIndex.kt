// achates-fixture
// source: pitfall
// feature: PitBoundsLongIndex
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks, pitfall:narrow-cast

package pitfall

// Twin of the Java file; `i.toInt()` is l2i.
fun at(a: IntArray, i: Long): Int = a[i.toInt()]

fun store(a: IntArray, i: Long, v: Int) {
    a[i.toInt()] = v
}

fun atMasked(a: IntArray, i: Long): Int = a[(i and 0x7fffffffL).toInt()]

fun atHighHalf(a: IntArray, i: Long): Int = a[(i ushr 32).toInt()]

fun atComposed(a: IntArray, hi: Int, lo: Int): Int {
    val i = (hi.toLong() shl 32) or (lo.toLong() and 0xffffffffL)
    return a[i.toInt()]
}

fun guarded(a: IntArray, i: Long): Int = if (i < a.size.toLong()) a[i.toInt()] else -1

fun viaLength(a: IntArray): Int {
    val n = a.size.toLong()
    return a[n.toInt() - 1]
}

fun longAt(a: LongArray, i: Long): Long = a[i.toInt()]

fun byteAt(a: ByteArray, i: Long): Int = a[i.toInt()].toInt()
