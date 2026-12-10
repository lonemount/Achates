// achates-fixture
// source: jvm-spec
// feature: CallExnCtor
// compilers: javac, ecj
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

package spec;

// `invokespecial` of the constructors of a predefined exception class, `<init>()V` and `<init>(Ljava/lang/String;)V` (JVMS 6.5;
// docs/ir-spec.md L35: the constructor is modeled, the message is an `ldc` that the lifter drops, and an exception has no message
// and no field in the model, D11). `msgOnly` and `conditional` throw with a message, `noArg` and `bothForms` with and without one,
// `dropped` makes an exception and never throws it (`pop` of an exception entry). `ioExn` and `errorExn` are the near-misses:
// `java.io.IOException` is no predefined class, and no model throws a `java.lang.Error` (docs/promise/assumptions.md section 5), so
// `new` of either is refused (a platform class that is not predefined, L31), and its constructor has no model. Nothing else is
// refused in them.
public final class CallExnCtor {
    static int msgOnly(int x) { throw new IllegalStateException("bad state"); }
    static int conditional(int x) {
        if (x < 0) { throw new IllegalArgumentException("negative"); }
        return x;
    }
    static int noArg(int x) {
        if (x == 0) { throw new ArithmeticException(); }
        return 100 / x;
    }
    static int bothForms(int x) {
        if (x < 0) { throw new UnsupportedOperationException("neg"); }
        if (x == 0) { throw new UnsupportedOperationException(); }
        return x;
    }
    static int dropped(int x) {
        new IllegalStateException("never thrown");
        return x;
    }
    static int ioExn(int x) throws java.io.IOException { throw new java.io.IOException("io"); }
    static int errorExn(int x) { throw new Error("fatal"); }
}
