// achates-fixture
// source: jvm-spec
// feature: JdkArraycopy
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `System.arraycopy` on two distinct arrays of one primitive type (docs/ir-spec.md 7.2 E2). Kotlin's
// `System` is `java.lang.System`; the six array classes are `int[]`, `long[]`, `byte[]`, `short[]`, `char[]` and `boolean[]`.
fun copyI(src: IntArray, sp: Int, dst: IntArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyJ(src: LongArray, sp: Int, dst: LongArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyB(src: ByteArray, sp: Int, dst: ByteArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyS(src: ShortArray, sp: Int, dst: ShortArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyC(src: CharArray, sp: Int, dst: CharArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyZ(src: BooleanArray, sp: Int, dst: BooleanArray, dp: Int, n: Int) {
    System.arraycopy(src, sp, dst, dp, n)
}

fun copyHead(src: IntArray, dst: IntArray) {
    System.arraycopy(src, 0, dst, 0, 1)
}

fun copyAll(src: IntArray, dst: IntArray): Int {
    val n = Math.min(src.size, dst.size)
    System.arraycopy(src, 0, dst, 0, n)
    return n
}

fun copyZeroAtEnd(src: IntArray, dst: IntArray) {
    System.arraycopy(src, src.size, dst, dst.size, 0)
}

fun copyTail(src: LongArray, dst: LongArray) {
    System.arraycopy(src, src.size - 1, dst, dst.size - 1, 1)
}

fun copyFresh(src: IntArray): IntArray {
    val t = IntArray(src.size)
    System.arraycopy(src, 0, t, 0, src.size)
    return t
}

fun copyThenRead(src: ByteArray, dst: ByteArray, n: Int): Int {
    System.arraycopy(src, 0, dst, 0, n)
    return dst[0] + dst.size
}
