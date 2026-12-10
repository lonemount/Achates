// achates-fixture
// source: jvm-spec
// feature: ConstStringToExn
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `ldc` of a String constant whose only use is the argument of an exception constructor
// (docs/ir-spec.md L29, L35). The model drops the message (D11). Awkward constants: empty, a quote, a backslash, a newline,
// a character above 0x7f, a NUL, a surrogate pair and a lone surrogate. None of them is read.
fun check(n: Int): Int {
    if (n < 0) throw IllegalArgumentException("negative")
    return n
}

fun twoMessages(a: Int, b: Int): Int {
    if (a < 0) throw IllegalArgumentException("a is negative")
    if (b < 0) throw IllegalStateException("b is negative")
    return a + b
}

fun sameTextTwice(n: Int): Int {
    if (n == 1) throw UnsupportedOperationException("same")
    if (n == 2) throw RuntimeException("same")
    return n
}

fun noMessage(n: Int): Int {
    if (n == 0) throw IllegalArgumentException()
    return n
}

fun emptyMessage(n: Int): Int {
    if (n == 0) throw IllegalStateException("")
    return n
}

fun oddText(n: Int): Int {
    if (n == 1) throw UnsupportedOperationException("quote \" backslash \\ newline \n tab \t")
    if (n == 2) throw ArithmeticException("e-acute é snowman ☃")
    if (n == 3) throw IllegalStateException("nul \u0000 in the middle")
    if (n == 4) throw IndexOutOfBoundsException("pair 😀 end")
    if (n == 5) throw NullPointerException("lone \uD800 surrogate")
    return n
}

fun inLoop(a: IntArray) {
    var i = 0
    while (i < a.size) {
        if (a[i] < 0) throw ArrayIndexOutOfBoundsException("element is negative")
        i++
    }
}
