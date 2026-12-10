// achates-fixture
// source: ownership-rule
// feature: OwnExnThrowNonFresh
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:athrow
// evidence: none
// covers: rule:exceptions
// method: nothing
// method: rethrow
// reason: UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;

package ownership;

// A `throw` of anything but a fresh exception of a modeled class. An exception has no value in the model (D11): `athrow` is lifted
// only when its operand is an initialized exception entry that `new` made (docs/ir-spec.md L35), and every other operand is
// `UNSUPPORTED_INSN:athrow`. `throw null` is the one non-fresh operand that has no type of the platform in the signature or a local.
// `rethrow` is the case the entry is named for, `throw e` for an exception that was passed in: its parameter has a platform
// class as its type, so the method is refused for its signature before an `athrow` is looked at (section 7: the type rows are
// asked only when steps 1 and 2 found nothing).
public final class OwnExnThrowNonFresh {
    static int nothing(int x) {
        if (x > 0) throw null;
        return x;
    }
    static void rethrow(RuntimeException e) { throw e; }
}
