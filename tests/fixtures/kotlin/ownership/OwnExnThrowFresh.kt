// achates-fixture
// source: ownership-rule
// feature: OwnExnThrowFresh
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions
// method: check
// method: always

package ownership

// Twin of the Java file: `throw IllegalArgumentException("x")`, a fresh exception of a predefined class with a constant message
// (docs/ir-spec.md L35). The model throws the class and keeps no message (D11). `always` has no `return`.
fun check(x: Int): Int {
    if (x < 0) throw IllegalArgumentException("x")
    return x
}

fun always(x: Int): Int {
    throw IllegalArgumentException("x")
}
