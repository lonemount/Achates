// achates-fixture
// source: jvm-spec
// feature: CallPrivate
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: <init>(I)V
// method: twice()I
// method: bump(I)V
// method: sq(I)I
// method: viaTwice()I
// method: addBumped(I)V
// method: staticCaller
// method: callSq
// method: CallPrivate$Inner#<init>(I)V
// method: CallPrivate$Inner#secret()I
// method: CallPrivate$Inner#open()I
// method: peekInner
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.CallPrivate$Inner#secret()I
// evidence: none

package spec;

// A call of a `private` method (JVMS 6.5 `invokevirtual`, `invokespecial`, `invokestatic`; docs/ir-spec.md L19 and L34): the
// method cannot be overridden, so the instance call is `dispatch: exact`, and it is linked (L19 (c)) when the method is private in
// the caller's own class. javac and ECJ at release 21 write `invokevirtual` for it, and `invokestatic` for the private static
// `sq`. `staticCaller` calls a private method on a parameter, from a static method of the class. The nested class `Inner` has a
// private method that its own `open` calls, which is linked; `peekInner` calls it from the outer class, which the nest allows
// and L19 (c) leaves out ("a private method of a nestmate ... is left out": the callee has no model for this caller), so
// `peekInner` is refused with `UNKNOWN_EXTERNAL` for `secret`, and its own judgement is the only one that fails. Kotlin forbids
// that call in the source, so the Kotlin twin has no `peekInner`.
public final class CallPrivate {
    int n;

    CallPrivate(int n) { this.n = n; }

    private int twice() { return n + n; }

    private void bump(int d) { n += d; }

    private static int sq(int x) { return x * x; }

    int viaTwice() { return twice() + 1; }

    void addBumped(int d) {
        bump(d);
        bump(d + 1);
    }

    static int staticCaller(CallPrivate p) { return p.twice(); }

    static int callSq(int x) { return sq(x) + sq(x + 1); }

    static int peekInner(Inner i) { return i.secret(); }

    static CallPrivate gen(int seed) { return new CallPrivate(seed * 3 - 2); }

    static final class Inner {
        int v;

        Inner(int v) { this.v = v; }

        private int secret() { return v * 2; }

        int open() { return secret() + 1; }

        static Inner gen(int seed) { return new Inner(seed - 1); }
    }
}
