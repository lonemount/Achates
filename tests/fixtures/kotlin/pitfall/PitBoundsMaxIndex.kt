// achates-fixture
// source: pitfall
// feature: PitBoundsMaxIndex
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall

// Twin of the Java file.
fun atMax(a: IntArray): Int = a[Int.MAX_VALUE]

fun atMin(a: IntArray): Int = a[Int.MIN_VALUE]

fun storeAtMax(a: IntArray) {
    a[Int.MAX_VALUE] = 1
}

fun atIndex(a: IntArray, i: Int): Int = a[i]

fun atIndexPlus(a: IntArray, i: Int): Int = a[i + 1]

fun atIndexMinus(a: IntArray, i: Int): Int = a[i - 1]

fun negateIndex(a: IntArray, i: Int): Int = a[if (i < 0) -i else i]

fun halfUnsigned(a: IntArray, i: Int): Int = a[i ushr 1]

fun maskedIndex(a: IntArray, i: Int): Int = a[i and 0x7fffffff]

fun wrapIndex(a: IntArray, i: Int): Int = a[(i + a.size) % a.size]

fun mulIndex(a: IntArray, i: Int): Int = a[i * 2]

fun longAtMax(a: LongArray): Long = a[Int.MAX_VALUE]

fun byteAtIndex(a: ByteArray, i: Int): Int = a[i].toInt()
