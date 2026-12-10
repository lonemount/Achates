// achates-fixture
// source: promoted:review-M4-T1c
// feature: NullMessage
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package review;

/*
 * Finding 3 (M4-T1c review, round 1). A modeled constructor `(Ljava/lang/String;)V` whose argument is a null entry (L22): javac writes
 * `aconst_null; checkcast java/lang/String` for the cast and `aconst_null; astore; aload` for the local. L35 drops the popped argument
 * ("a text entry (L29) or none"); the translator stops the tool instead ("the constructor needs the text entry of its message on the
 * stack"), a LiftFailure on a class that the JVM verifies and runs. The JVM throws the exception with a null message, so the faithful
 * model is `throw` of the class (ACCEPT); a refusal with a reason at the instruction would be sound too, but a failure is neither.
 */
public class NullMessage {
    static void cast() {
        throw new IllegalStateException((String) null);
    }

    static void local() {
        String s = null;
        throw new Plain(s);
    }
}

class Plain extends RuntimeException {
    Plain() {
        super();
    }

    Plain(String s) {
        super(s);
    }
}
