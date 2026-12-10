// achates-fixture
// source: jvm-spec
// feature: ThrowFresh
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `athrow` of a freshly constructed exception, with no handler: `new E; dup; invokespecial E.<init>()V; athrow`
// (docs/ir-spec.md L35). The exception is its class and nothing else (D11), and the statement ends the method. A method
// that only throws has a result type it never produces (`int`, `long`, an array); `afterWrite` writes a parameter first
// (the state after a throw is not compared, docs/promise/same-behavior.md 3.2); `viaCall` throws through a callee; and
// `notThrown` makes an exception object and drops it (`pop` of the exception entry), which has no effect.
public final class ThrowFresh {
    static void always(int x) { throw new IllegalStateException(); }
    static int alwaysInt(int x) { throw new UnsupportedOperationException(); }
    static long alwaysLong(long x) { throw new IllegalArgumentException(); }
    static int[] alwaysArray(int n) { throw new ArithmeticException(); }
    static void afterWrite(int[] a) {
        a[0] = 1;
        throw new IllegalStateException();
    }
    static int viaCall(int x) {
        always(x);
        return x;
    }
    static int notThrown(int x) {
        new RuntimeException();
        return x + 1;
    }
}
