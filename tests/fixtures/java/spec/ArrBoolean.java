// achates-fixture
// source: jvm-spec
// feature: ArrBoolean
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array
// method: fresh
// bound: n in -3..40
// method: load
// method: store
// method: set
// method: flip
// method: xorIn
// method: count
// method: andAll

package spec;

// newarray boolean, baload, bastore on a boolean[]: an element is 0 or 1 (the type of the array, not the opcode, says that it
// is a bit and not a signed byte; JVMS 6.5 bastore stores `value & 1` into a boolean array). `store` takes a boolean
// parameter (assumption `in_range`), `xorIn` is baload, ixor, bastore on 0/1 values.
public final class ArrBoolean {
    static boolean[] fresh(int n) {
        boolean[] a = new boolean[n];
        for (int i = 0; i < n; i++) { a[i] = (i & 1) == 0; }
        return a;
    }
    static boolean load(boolean[] a, int i) { return a[i]; }
    static void store(boolean[] a, int i, boolean v) { a[i] = v; }
    static void set(boolean[] a, int i) { a[i] = true; }
    static void flip(boolean[] a, int i) { a[i] = !a[i]; }
    static void xorIn(boolean[] a, int i, boolean v) { a[i] ^= v; }
    static int count(boolean[] a) {
        int c = 0;
        for (int i = 0; i < a.length; i++) { if (a[i]) { c++; } }
        return c;
    }
    static boolean andAll(boolean[] a) {
        boolean r = true;
        for (int i = 0; i < a.length; i++) { r &= a[i]; }
        return r;
    }
}
