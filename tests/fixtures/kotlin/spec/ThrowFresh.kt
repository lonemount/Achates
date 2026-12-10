// achates-fixture
// source: jvm-spec
// feature: ThrowFresh
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `athrow` of a freshly constructed exception, with no handler (docs/ir-spec.md L35). The exception is its
// class and nothing else (D11). A function that only throws has a result type it never produces; `afterWrite` writes a parameter
// first; `viaCall` throws through a callee; `notThrown` makes an exception object and drops it.
fun always(x: Int) {
    throw IllegalStateException()
}

fun alwaysInt(x: Int): Int {
    throw UnsupportedOperationException()
}

fun alwaysLong(x: Long): Long {
    throw IllegalArgumentException()
}

fun alwaysArray(n: Int): IntArray {
    throw ArithmeticException()
}

fun afterWrite(a: IntArray) {
    a[0] = 1
    throw IllegalStateException()
}

fun viaCall(x: Int): Int {
    always(x)
    return x
}

fun notThrown(x: Int): Int {
    RuntimeException()
    return x + 1
}
