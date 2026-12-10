// achates-fixture
// source: ownership-rule
// feature: OwnExnErrorChain
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:exceptions
// method: chain
// method: jdkError
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: jdkAssertion
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL
// method: jdkStackOverflow
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL

package ownership

// Twin of the Java file: no model throws a `java.lang.Error` (decision "M3-T9c"; docs/promise/assumptions.md section 5). `chain` throws
// an analysed class that extends `Error` (its `new` is `UNSUPPORTED_TYPE` with its descriptor, docs/ir-spec.md L31); the other three throw
// the JDK's own `Error`, `AssertionError` and `StackOverflowError` (`UNSUPPORTED_INSN:new`). Each `new` is followed by the call of a
// constructor that has no model (L33, L35: `UNKNOWN_EXTERNAL`).
fun chain(x: Int): Int {
    if (x < 0) throw Fatal()
    return x
}

fun jdkError(x: Int): Int {
    if (x < 0) throw Error()
    return x
}

fun jdkAssertion(x: Int): Int {
    if (x < 0) throw AssertionError()
    return x
}

fun jdkStackOverflow(x: Int): Int {
    if (x < 0) throw StackOverflowError()
    return x
}

class Fatal : Error {
    constructor() : super()
}
