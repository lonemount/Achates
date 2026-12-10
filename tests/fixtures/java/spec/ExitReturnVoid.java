// achates-fixture
// source: jvm-spec
// feature: ExitReturnVoid
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `return` (void) from a method whose only effect is on a parameter: the array is the output (the model returns it as the
// updated parameter). `noopArray` writes nothing and `noopScalar` has no array at all (its result is unit). `earlyReturn` and
// `firstMatch` leave from several places, the last of them from inside a loop; `twoArrays` writes two parameters of two types.
public final class ExitReturnVoid {
    static void zeroFirst(int[] a) { a[0] = 0; }
    static void fillAll(int[] a, int v) { for (int i = 0; i < a.length; i++) { a[i] = v; } }
    static void noopArray(int[] a) { }
    static void noopScalar(int x) { }
    static void earlyReturn(int[] a, int i) {
        if (i < 0) { return; }
        if (i >= a.length) { return; }
        a[i] = 1;
    }
    static void firstMatch(int[] a, int n) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == n) { return; }
            a[i] = n;
        }
    }
    static void twoArrays(int[] a, long[] b) { a[0] = 1; b[0] = 2L; }
}
