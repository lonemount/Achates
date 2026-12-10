// achates-fixture
// source: jvm-spec
// feature: SwitchOnNarrow
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: a `when` on a Byte, a Short or a Char with constant keys, which kotlinc turns into a tableswitch or
// a lookupswitch where it can. Kotlin has no fall-through, so `fallThrough` is not here.
fun onCharSparse(c: Char): Int {
    return when (c) {
        'a' -> 1
        'z' -> 2
        '\u0000' -> 3
        '￿' -> 4
        else -> 0
    }
}

fun onCharDense(c: Char): Int {
    return when (c) {
        'a' -> 10
        'b' -> 11
        'c' -> 12
        'd' -> 13
        else -> -1
    }
}

fun onByteSparse(b: Byte): Int {
    return when (b) {
        (-128).toByte() -> 1
        (-1).toByte() -> 2
        0.toByte() -> 3
        127.toByte() -> 4
        else -> 0
    }
}

fun onByteDense(b: Byte): Int {
    return when (b) {
        (-2).toByte() -> 20
        (-1).toByte() -> 21
        0.toByte() -> 22
        1.toByte() -> 23
        2.toByte() -> 24
        else -> -1
    }
}

fun onShort(s: Short): Int {
    return when (s) {
        (-32768).toShort() -> 1
        0.toShort() -> 2
        255.toShort() -> 3
        32767.toShort() -> 4
        else -> 0
    }
}
