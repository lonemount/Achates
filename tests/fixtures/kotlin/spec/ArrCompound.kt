// achates-fixture
// source: jvm-spec
// feature: ArrCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound

package spec

// Twin of the Java file: compound assignment and increment on an array element. Kotlin's `a[i] += x` and `a[i]++` evaluate
// the array and the index once. On Byte, Short and Char elements `+=` with an Int does not compile, so the narrowing is written:
// `a[i] = (a[i] + x).toByte()`; `a[i]++` on a ByteArray or CharArray is allowed and wraps.
fun addTo(a: IntArray, i: Int, x: Int) {
    a[i] += x
}

fun incr(a: IntArray, i: Int) {
    a[i]++
}

fun postInc(a: IntArray, i: Int): Int = a[i]++

fun preInc(a: IntArray, i: Int): Int = ++a[i]

fun postDec(a: IntArray, i: Int): Int = a[i]--

fun bits(a: IntArray, i: Int) {
    a[i] = a[i] shl 3
    a[i] = a[i] ushr 1
    a[i] = a[i] xor 0x55
}

fun longAdd(a: LongArray, i: Int, x: Long) {
    a[i] += x
}

fun longPostInc(a: LongArray, i: Int): Long = a[i]++

fun byteAdd(a: ByteArray, i: Int, x: Int) {
    a[i] = (a[i] + x).toByte()
}

fun byteIncr(a: ByteArray, i: Int) {
    a[i]++
}

fun shortMul(a: ShortArray, i: Int, x: Int) {
    a[i] = (a[i] * x).toShort()
}

fun charIncr(a: CharArray, i: Int) {
    a[i]++
}

fun charAdd(a: CharArray, i: Int, x: Int) {
    a[i] = a[i] + x
}
