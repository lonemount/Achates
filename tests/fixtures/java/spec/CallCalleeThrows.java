// achates-fixture
// source: jvm-spec
// feature: CallCalleeThrows
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: div(II)I
// method: viaCall(II)I
// method: viaTwo(II)I
// method: guarded(II)I
// method: divLong(JJ)J
// method: viaLong(JJ)J
// method: deep(I)I
// bound: n in -3..200

package spec;

// A callee that throws (`idiv` and `ldiv` by zero, ArithmeticException): the caller does not catch it, so the exception ends
// the caller too, and the work after the call does not happen. `viaTwo` is two frames above the throw, `guarded` calls only on
// one branch, and `deep` throws at the bottom of a recursion of `n` calls: `n == 0` throws, a negative `n` returns.
public final class CallCalleeThrows {
    static int div(int a, int b) { return a / b; }
    static int viaCall(int a, int b) { return div(a, b) + 7; }
    static int viaTwo(int a, int b) { return viaCall(a, b) * 2; }
    static int guarded(int a, int b) {
        if (a > 0) return div(a, b);
        return a;
    }
    static long divLong(long a, long b) { return a / b; }
    static long viaLong(long a, long b) { return divLong(a, b) - 1L; }
    static int deep(int n) {
        if (n <= 0) return 10 / n;
        return deep(n - 1) + 1;
    }
}
