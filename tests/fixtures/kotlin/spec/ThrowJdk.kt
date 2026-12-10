// achates-fixture
// source: jvm-spec
// feature: ThrowJdk
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: one function for each of the twelve predefined exception classes of D11 (docs/ir-spec.md 2.6), each
// throwing a new instance through its no-argument constructor. Kotlin's `Exception`, `RuntimeException`, `IllegalStateException`
// and the others are aliases of the JDK's classes, so the class in the class file is `java/lang/...` as in Java.
fun npe(x: Int): Int {
    throw NullPointerException()
}

fun aioobe(x: Int): Int {
    throw ArrayIndexOutOfBoundsException()
}

fun ioobe(x: Int): Int {
    throw IndexOutOfBoundsException()
}

fun arith(x: Int): Int {
    throw ArithmeticException()
}

fun negSize(x: Int): Int {
    throw NegativeArraySizeException()
}

fun arrayStore(x: Int): Int {
    throw ArrayStoreException()
}

fun illegalArg(x: Int): Int {
    throw IllegalArgumentException()
}

fun illegalState(x: Int): Int {
    throw IllegalStateException()
}

fun unsupported(x: Int): Int {
    throw UnsupportedOperationException()
}

fun runtime(x: Int): Int {
    throw RuntimeException()
}

fun exception(x: Int): Int {
    throw Exception()
}

fun throwable(x: Int): Int {
    throw Throwable()
}
