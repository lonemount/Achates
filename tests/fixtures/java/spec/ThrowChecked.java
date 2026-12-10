// achates-fixture
// source: jvm-spec
// feature: ThrowChecked
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A method that declares `throws Exception` and throws it. A checked exception is the same to the JVM as an unchecked one:
// `throws` is an attribute that the verifier ignores, so the lifter reads the same `athrow` (docs/ir-spec.md L35). The
// application's checked exception `Checked` extends `java.lang.Exception`, which is predefined, with constructors that only
// call the superclass's, so it is a modeled exception class (2.6). `caller` calls a method that throws: the exception passes
// through (no handler: a `try` would be `EXCEPTION_HANDLER`). Java only: Kotlin has no checked exceptions, so its
// twin would be `ThrowAppExn`.
public final class ThrowChecked {
    static int plain(int x) throws Exception { throw new Exception(); }
    static int withMessage(int x) throws Exception { throw new Exception("checked"); }
    static int app(int x) throws Checked {
        if (x < 0) throw new Checked("negative");
        return x;
    }
    static int declared(int x) throws Exception { return x + 1; }
    static int caller(int x) throws Exception { return app(x) + declared(x); }
}

final class Checked extends Exception {
    Checked() { super(); }
    Checked(String message) { super(message); }
}
