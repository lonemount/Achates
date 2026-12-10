// achates-fixture
// source: jvm-spec
// feature: JdkNarrowArgs
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: calls of the whole-array `Arrays.fill` rows with a `Byte`, `Short`, `Char` or `Boolean` argument that the IR
// shows to be in range of the parameter (docs/ir-spec.md 7.2 E2 item 2, L19 (d), 3.2.3): a parameter, a conversion, a constant, an
// array element, a call's result, a local, a conditional, a comparison, a negation and a conjunction. `b.toShort()` is the
// widening `i2s` that kotlinc writes for a `Byte` where a `Short` is wanted (a `Byte` is in range of `Short` anyway).
fun inc(b: Byte): Byte = (b + 1).toByte()

fun fillBParam(a: ByteArray, v: Byte) {
    java.util.Arrays.fill(a, v)
}

fun fillBCast(a: ByteArray, x: Int) {
    java.util.Arrays.fill(a, x.toByte())
}

fun fillBConst(a: ByteArray) {
    java.util.Arrays.fill(a, (-5).toByte())
}

fun fillBFromArray(a: ByteArray, src: ByteArray, i: Int) {
    java.util.Arrays.fill(a, src[i])
}

fun fillBFromCall(a: ByteArray, v: Byte) {
    java.util.Arrays.fill(a, inc(v))
}

fun fillBLocal(a: ByteArray, x: Int) {
    val t = (x * 3).toByte()
    java.util.Arrays.fill(a, t)
}

fun fillBTernary(a: ByteArray, f: Boolean, x: Byte, y: Byte) {
    java.util.Arrays.fill(a, if (f) x else y)
}

fun fillSParam(a: ShortArray, v: Short) {
    java.util.Arrays.fill(a, v)
}

fun fillSCast(a: ShortArray, x: Int) {
    java.util.Arrays.fill(a, x.toShort())
}

fun fillSFromByte(a: ShortArray, b: Byte) {
    java.util.Arrays.fill(a, b.toShort())
}

fun fillCParam(a: CharArray, c: Char) {
    java.util.Arrays.fill(a, c)
}

fun fillCCast(a: CharArray, x: Int) {
    java.util.Arrays.fill(a, x.toChar())
}

fun fillCPlusOne(a: CharArray, c: Char) {
    java.util.Arrays.fill(a, c + 1)
}

fun fillZParam(a: BooleanArray, v: Boolean) {
    java.util.Arrays.fill(a, v)
}

fun fillZCompare(a: BooleanArray, x: Int, y: Int) {
    java.util.Arrays.fill(a, x < y)
}

fun fillZNot(a: BooleanArray, v: Boolean) {
    java.util.Arrays.fill(a, !v)
}

fun fillZAnd(a: BooleanArray, p: Boolean, q: Boolean) {
    java.util.Arrays.fill(a, p && q)
}
