// achates-fixture
// source: jvm-spec
// feature: ArrNullLocal
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null

package spec

// Twin of the Java file: a nullable local that holds null is asserted non-null with `!!` and indexed. kotlinc writes
// Intrinsics.checkNotNull for `!!` (L29 of docs/ir-spec.md: a check.nonnull), which throws NullPointerException, as the
// array instruction would. The null check comes before the bounds check here too.
fun loadNull(): Int {
    val a: IntArray? = null
    return a!![0]
}

fun storeNull(i: Int) {
    val a: IntArray? = null
    a!![i] = 1
}

fun lengthNull(): Int {
    val a: IntArray? = null
    return a!!.size
}

fun loadNullLong(): Long {
    val a: LongArray? = null
    return a!![0]
}

fun loadNullByte(): Int {
    val a: ByteArray? = null
    return a!![0].toInt()
}

fun loadNullShort(): Int {
    val a: ShortArray? = null
    return a!![0].toInt()
}

fun loadNullChar(): Int {
    val a: CharArray? = null
    return a!![0].code
}

fun loadNullBool(): Boolean {
    val a: BooleanArray? = null
    return a!![0]
}

fun storeNullLong(v: Long) {
    val a: LongArray? = null
    a!![0] = v
}

fun indexAfterNull(x: Int): Int {
    val a: IntArray? = null
    val v = a!![x]
    return v + 1
}

fun fineAfterAssign(x: Int): Int {
    var a: IntArray? = null
    a = IntArray(4)
    return a[x and 3]
}
