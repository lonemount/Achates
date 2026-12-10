// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyMixed
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: sameTypeControl
// method: nullSrcTakesDstType
// method: nullDstTakesSrcType
// method: nullThenRange
// method: intToLong
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: longToInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: byteToBoolean
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: shortToChar
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: charToInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: bothNull
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none

package spec

// Twin of the Java file: `System.arraycopy` between arrays of two element types, which E2 does not link, and with `null` for one
// operand, which takes the other's type (docs/ir-spec.md 7.2 E2 item 3).
fun sameTypeControl(a: IntArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

fun intToLong(a: IntArray, b: LongArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

fun longToInt(a: LongArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

fun byteToBoolean(a: ByteArray, b: BooleanArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

fun shortToChar(a: ShortArray, b: CharArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

fun charToInt(a: CharArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, 0)
}

fun nullSrcTakesDstType(b: LongArray) {
    System.arraycopy(null, 0, b, 0, 1)
}

fun nullDstTakesSrcType(a: CharArray) {
    System.arraycopy(a, 0, null, 0, 1)
}

fun nullThenRange(a: ShortArray) {
    System.arraycopy(a, -1, null, -1, -1)
}

fun bothNull() {
    System.arraycopy(null, 0, null, 0, 0)
}
