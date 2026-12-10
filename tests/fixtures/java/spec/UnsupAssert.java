// achates-fixture
// source: jvm-spec
// feature: UnsupAssert
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT, UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL:java.lang.AssertionError#<init>()V
// evidence: none

package spec;

// An `assert` statement. The compilers write a test of the static field `$assertionsDisabled` (`getstatic`, a link of L38.1 and L38.2,
// but its `<clinit>` calls `desiredAssertionStatus`, outside L38.3's grammar: `CLINIT_SIDE_EFFECT`) and, when the condition is false,
// `new AssertionError` and its constructor: `AssertionError` is a platform class that is not predefined (`UNSUPPORTED_INSN:new`, L31)
// and its constructor has no model (`UNKNOWN_EXTERNAL`, L33). No model throws an `Error` (docs/promise/assumptions.md section 5).
// The public-program adapter turns an `assert` into an `if` and a `throw` for this reason (docs/fixture-format.md 13.2).
public final class UnsupAssert {
    static int check(int x) {
        assert x > 0;
        return x;
    }
}
