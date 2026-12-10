// achates-fixture
// source: jvm-spec
// feature: CallReturnsArray
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: make
// bound: n in -3..40
// method: copyOf
// method: grid
// bound: r in -3..40, c in -3..40
// method: useMade
// bound: n in -3..40
// method: makeAndSet
// bound: n in -3..40
// method: chain
// bound: n in -3..40
// method: keep
// bound: n in -3..40
// method: twoCalls
// bound: n in -3..40
// method: viaCopy
// method: gridSum
// bound: r in -3..40, c in -3..40

package spec;

// `invokestatic` of a method that returns an array (JVMS 6.5 `invokestatic`, `areturn`; docs/ir-spec.md L19: the result is a
// temporary of the array type). An accepted callee returns a fresh array that nothing else holds, so the caller owns the result
// (docs/ownership.md section 5.1, rule 6: the target is a new root): it reads it (`useMade`), writes it and returns it
// (`makeAndSet`), returns it as it stands (`chain`), moves it into a row of a parameter (`keep`, `fresh-allocations`) and calls
// the maker twice (`twoCalls`). `copyOf` copies the elements of a parameter into a new array, which is how a method gives its
// caller an array that is not the parameter. `grid` returns a two-dimensional array.
public final class CallReturnsArray {
    static int[] make(int n, int v) {
        int[] t = new int[n];
        for (int i = 0; i < n; i++) { t[i] = v; }
        return t;
    }
    static int[] copyOf(int[] a) {
        int[] r = new int[a.length];
        for (int i = 0; i < a.length; i++) { r[i] = a[i]; }
        return r;
    }
    static int[][] grid(int r, int c) { return new int[r][c]; }
    static int useMade(int n) {
        int[] t = make(n, 3);
        int s = 0;
        for (int i = 0; i < n; i++) { s += t[i]; }
        return s + t.length;
    }
    static int[] makeAndSet(int n) {
        int[] t = make(n, 0);
        t[0] = 9;
        return t;
    }
    static int[] chain(int n) { return make(n, 5); }
    static void keep(int[][] m, int n) { m[0] = make(n, 1); }
    static int twoCalls(int n) {
        int[] a = make(n, 1);
        int[] b = copyOf(a);
        b[0] = 7;
        return a[0] + b[0] + a.length;
    }
    static int viaCopy(int[] a) {
        int[] c = copyOf(a);
        c[0] += 1;
        return c[0] + a[0];
    }
    static int gridSum(int r, int c) {
        int[][] g = grid(r, c);
        g[0][0] = 4;
        return g[0][0] + g.length;
    }
}
