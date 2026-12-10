// achates-fixture
// source: jvm-spec
// feature: CallExnCtor
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions
// method: msgOnly
// method: conditional
// method: noArg
// method: bothForms
// method: dropped
// method: ioExn
// verdict: REJECT
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL:java.io.IOException#<init>(Ljava/lang/String;)V
// evidence: none
// covers: rule:exceptions
// method: errorExn
// verdict: REJECT
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL:java.lang.Error#<init>(Ljava/lang/String;)V
// evidence: none
// covers: rule:exceptions

package spec

// Twin of the Java file: the constructors `()V` and `(Ljava/lang/String;)V` of the predefined exception classes (L35), an exception
// that is made and never thrown, and the two near-misses, `java.io.IOException` (no predefined class) and `java.lang.Error` (no
// model throws one).
fun msgOnly(x: Int): Int {
    throw IllegalStateException("bad state")
}

fun conditional(x: Int): Int {
    if (x < 0) {
        throw IllegalArgumentException("negative")
    }
    return x
}

fun noArg(x: Int): Int {
    if (x == 0) {
        throw ArithmeticException()
    }
    return 100 / x
}

fun bothForms(x: Int): Int {
    if (x < 0) {
        throw UnsupportedOperationException("neg")
    }
    if (x == 0) {
        throw UnsupportedOperationException()
    }
    return x
}

fun dropped(x: Int): Int {
    IllegalStateException("never thrown")
    return x
}

fun ioExn(x: Int): Int {
    throw java.io.IOException("io")
}

fun errorExn(x: Int): Int {
    throw Error("fatal")
}
