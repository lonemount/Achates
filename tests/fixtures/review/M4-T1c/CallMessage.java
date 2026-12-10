// achates-fixture
// source: promoted:review-M4-T1c
// feature: CallMessage
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: k()V
// method: jdk()V
// method: msg()Ljava/lang/String;
// reason: UNSUPPORTED_TYPE, UNSUPPORTED_INSN

package review;

/*
 * Finding 4 (M4-T1c review, round 1). The message of a modeled exception constructor is the result of a static call that returns a
 * String. Steps 1 to 3 give the caller no reason (the call's callee has no model: L19), so the lifter asks the structurer about the
 * block form of L19, in which the call's result is an opaque entry; the translator then meets the constructor with that entry where it
 * wants a text entry and stops the tool with a LiftFailure. Section 7 says such a method is refused with UNKNOWN_EXTERNAL of the
 * callee (and the structurer's verdict), never failed. jdk() does the same through a JDK callee.
 */
public class CallMessage {
    static String msg() {
        return "m";
    }

    static void k() {
        throw new IllegalStateException(msg());
    }

    static void jdk() {
        throw new IllegalStateException(System.lineSeparator());
    }
}
