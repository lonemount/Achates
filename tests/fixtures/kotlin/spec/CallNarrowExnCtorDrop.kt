// achates-fixture
// source: jvm-spec
// feature: CallNarrowExnCtorDrop
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: takeByte
// method: takeBool
// method: plainByte
// method: modeledDropThenByte
// method: modeledDropThenBool
// method: dropThenByte
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenBool
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenBoth
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenByteMsg
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V, UNSUPPORTED_INSN:ldc
// evidence: none

package spec

// Twin of the Java file: an exception made with a constructor that has no model (`IllegalStateException(Throwable)`) and
// dropped, then a call with a `Byte` or `Boolean` argument that the IR shows in range. The only reason is the constructor's
// `dropThenByteMsg` uses `("m", null)`: its `ldc` is not followed by a modeled `(String)V` constructor, which is the only place L29 and L35
// take an `ldc` of a `String`, so `UNSUPPORTED_INSN:ldc` is a second reason beside the constructor's.
// (docs/ir-spec.md L19 (d), L35). The modeled constructor `(String)V` is the near-miss.
fun takeByte(b: Byte): Int = b.toInt()

fun takeBool(z: Boolean): Int = if (z) 1 else 0

fun plainByte(x: Int): Int = takeByte(x.toByte())

fun modeledDropThenByte(x: Int): Int {
    IllegalStateException("m")
    return takeByte(x.toByte())
}

fun modeledDropThenBool(x: Int): Int {
    IllegalStateException("m")
    return takeBool(x > 0)
}

fun dropThenByte(x: Int): Int {
    IllegalStateException(null as Throwable?)
    return takeByte(x.toByte())
}

fun dropThenBool(x: Int): Int {
    IllegalStateException(null as Throwable?)
    return takeBool(x > 0)
}

fun dropThenBoth(x: Int): Int {
    val a = takeByte(x.toByte())
    IllegalStateException(null as Throwable?)
    return a + takeBool(x > 0)
}

fun dropThenByteMsg(x: Int): Int {
    IllegalStateException("m", null)
    return takeByte(x.toByte())
}
