// achates-fixture
// source: pitfall
// feature: PitBoundsMinusOne
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall

// Twin of the Java file: `a[-1]` on an IntArray is `iconst_m1; iaload` and throws ArrayIndexOutOfBoundsException.
fun loadConst(a: IntArray): Int = a[-1]

fun storeConst(a: IntArray) {
    a[-1] = 1
}

fun loadBefore(a: IntArray, i: Int): Int = a[i - 1]

fun loadBeforeLong(a: LongArray, i: Int): Long = a[i - 1]

fun loadBeforeByte(a: ByteArray, i: Int): Int = a[i - 1].toInt()

fun loadBeforeShort(a: ShortArray, i: Int): Int = a[i - 1].toInt()

fun loadBeforeChar(a: CharArray, i: Int): Int = a[i - 1].code

fun loadBeforeBool(a: BooleanArray, i: Int): Boolean = a[i - 1]

fun storeBefore(a: IntArray, i: Int, v: Int) {
    a[i - 1] = v
}

fun lastOfEmpty(a: IntArray): Int = a[a.size - 1]

fun fromEnd(a: IntArray, k: Int): Int = a[a.size - k]

fun prev(a: IntArray, i: Int): Int = a[i] + a[i - 1]
