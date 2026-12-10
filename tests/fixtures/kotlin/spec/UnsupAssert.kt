// achates-fixture
// source: jvm-spec
// feature: UnsupAssert
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:getstatic, UNSUPPORTED_INSN:new, UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// evidence: none

package spec

// Twin of the Java file: `assert(x > 0)` is the standard library's inline function. kotlinc writes a test of the static field
// `kotlin._Assertions.ENABLED` (`getstatic`, L38) and, when the condition is false, `new AssertionError` with a message that is an
// `ldc` of a `String` outside the places of L29 and L35 (`UNSUPPORTED_INSN:ldc`) and a constructor with no model.
fun check(x: Int): Int {
    assert(x > 0)
    return x
}
