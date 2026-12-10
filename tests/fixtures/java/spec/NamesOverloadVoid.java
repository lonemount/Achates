// achates-fixture
// source: jvm-spec
// feature: NamesOverloadVoid
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Overloads that return `void`: `clear([I)V`, `clear([II)V`, `clear([[I)V` and `clear([J)I`, which returns a value, and `bump(I)V`
// beside `bump(IJ)V`. The suffix of `docs/naming.md`, "Names", "Overloads" spells a `void` return as `V` (`clear_[I_V`,
// `bump_I_V`, `bump_IJ_V`), so a name never depends on whether the method returns something. `callAll` calls every one of them,
// the `void` ones as statements (docs/ir-spec.md L19), and `clear([[I)V` calls `clear([I)V` on a row, a call that writes an
// array through an overload of its own name.
public final class NamesOverloadVoid {
    static void clear(int[] a) {
        for (int i = 0; i < a.length; i++) { a[i] = 0; }
    }
    static void clear(int[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = v; }
    }
    static void clear(int[][] m) {
        for (int i = 0; i < m.length; i++) { clear(m[i]); }
    }
    static int clear(long[] a) {
        for (int i = 0; i < a.length; i++) { a[i] = 0L; }
        return a.length;
    }
    static void bump(int x) { }
    static void bump(int x, long y) { }
    static int callAll(int[] a, int[] b, int[][] m, long[] l, int v) {
        clear(a);
        clear(b, v);
        clear(m);
        bump(v);
        bump(v, 3L);
        return clear(l) + v;
    }
}
