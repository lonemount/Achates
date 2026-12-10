// achates-fixture
// source: jvm-spec
// feature: LocalsRef
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// aload / astore of array references: the short forms for slots 0 to 3 and the indexed form from slot 4 (`sumFive` has five
// array parameters; `chain` stores into slots 1 to 4). A local is a reborrow of its parameter's array: a write through it is
// seen through the parameter. `reassignParam` and `swapLocals` assign to the locals of array parameters: the parameter's
// array (the root) is not the local, so the caller's argument keeps its identity and only its contents change. `twoTypes`
// reuses one slot for an int[] and then a long[] (two locals of two types, as for LocalsSlotReuse).
public final class LocalsRef {
    static int first(int[] a) { int[] b = a; return b[0]; }
    static int sumFive(int[] a, int[] b, int[] c, int[] d, int[] e) { return a[0] + b[0] + c[0] + d[0] + e[0]; }
    static int chain(int[] a) {
        int[] b = a; int[] c = b; int[] d = c; int[] e = d;
        e[0] = 7;
        return a[0];
    }
    static int reassignParam(int[] a, int[] b) {
        a = b;
        a[0] = 1;
        return b[0];
    }
    static void swapLocals(int[] a, int[] b) {
        int[] t = a; a = b; b = t;
        a[0] = 1;
        b[0] = 2;
    }
    static void twoTypes(int[] a, long[] b) {
        { int[] x = a; x[0] = 1; }
        { long[] y = b; y[0] = 2L; }
    }
}
