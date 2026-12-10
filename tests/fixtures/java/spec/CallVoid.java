// achates-fixture
// source: jvm-spec
// feature: CallVoid
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: fill
// method: callFill
// method: fillTwice
// method: fillRow
// method: sumFilled
// bound: n in -3..40
// method: swapFirst
// method: callSwap
// method: noop
// method: callNoop
// method: zero
// method: callZero

package spec;

// `invokestatic` of a method that returns `void` (JVMS 6.5 `invokestatic`; docs/ir-spec.md L19: the call is a statement, nothing is
// pushed) and writes an array that its caller passed. The caller's model runs the callee's model on a copy of the array and writes
// it back (docs/ownership.md section 2, "The call"), so what `fill` writes shows in the caller: through a parameter (`callFill`,
// `fillTwice`), through a row of a parameter (`fillRow`), through an array that the caller made (`sumFilled`). `swapFirst` writes
// both of its two arguments and `callSwap` passes two different parameters, which are disjoint (`docs/ownership.md` section 5.1,
// rule 3). `noop` is a `void` method with no effect, and `callNoop` goes on after it. `zero` takes a `byte[]`.
public final class CallVoid {
    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = v; }
    }
    static void callFill(int[] a, int v) { fill(a, v); }
    static void fillTwice(int[] a) {
        fill(a, 1);
        fill(a, 2);
    }
    static void fillRow(int[][] m, int v) { fill(m[0], v); }
    static int sumFilled(int n, int v) {
        int[] t = new int[n];
        fill(t, v);
        int s = 0;
        for (int i = 0; i < n; i++) { s += t[i]; }
        return s;
    }
    static void swapFirst(int[] a, int[] b) {
        int t = a[0];
        a[0] = b[0];
        b[0] = t;
    }
    static void callSwap(int[] a, int[] b) { swapFirst(a, b); }
    static void noop(int x) { }
    static int callNoop(int x) {
        noop(x);
        return x + 1;
    }
    static void zero(byte[] a) {
        for (int i = 0; i < a.length; i++) { a[i] = 0; }
    }
    static void callZero(byte[] a) { zero(a); }
}
