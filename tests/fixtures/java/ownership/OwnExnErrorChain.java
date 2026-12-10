// achates-fixture
// source: ownership-rule
// feature: OwnExnErrorChain
// compilers: javac, ecj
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

package ownership;

// No model throws a `java.lang.Error` (decision "M3-T9c"; docs/promise/assumptions.md section 5): a class whose chain passes
// `Error` reaches no predefined class, so it is not a modeled exception class (docs/ir-spec.md 2.6), and neither is `Error` or
// any of its platform subclasses, which are not predefined. `chain` throws an analysed class that extends `Error` (the class can be
// written and is analysed, so its `new` is `UNSUPPORTED_TYPE` with its descriptor, L31); the other three throw the JDK's own
// `Error`, `AssertionError` and `StackOverflowError` (a platform class that is not predefined: `UNSUPPORTED_INSN:new`). Each
// `new` is followed by the call of the class's constructor, which has no model either (L33, L35: a constructor of a class that
// is not modeled is `UNKNOWN_EXTERNAL` with the callee's id), so the reasons of each method are the two codes. The same chain
// through `RuntimeException` is the accept of `OwnExnAppClass`.
public final class OwnExnErrorChain {
    static int chain(int x) {
        if (x < 0) throw new Fatal();
        return x;
    }
    static int jdkError(int x) {
        if (x < 0) throw new Error();
        return x;
    }
    static int jdkAssertion(int x) {
        if (x < 0) throw new AssertionError();
        return x;
    }
    static int jdkStackOverflow(int x) {
        if (x < 0) throw new StackOverflowError();
        return x;
    }
}

final class Fatal extends Error {
    Fatal() { super(); }
}
