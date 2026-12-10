// achates-fixture
// source: jvm-spec
// feature: StackDupArr
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The stack forms that array code uses. dup2 copies the (array, index) pair for `a[i] += x`; dup_x2 puts a copy of an int
// value under the pair for `r = (a[i] = v)` and for `a[i]++` used as a value; dup2_x2 does the same for a long value. A chain
// `a[i] = b[i] = v` uses dup_x2 twice. Written under the same evaluation order as the JVM: the pair first, then the value.
public final class StackDupArr {
    static void dup2Int(int[] a, int i, int x) { a[i] += x; }
    static void dup2Long(long[] a, int i, long x) { a[i] += x; }
    static int dupX2Int(int[] a, int i, int v) { int r = (a[i] = v); return r; }
    static int dupX2Chain(int[] a, int[] b, int i, int v) { return a[i] = b[i] = v; }
    static int dupX2PostDec(int[] a, int i) { return a[i]--; }
    static long dup2X2Long(long[] a, int i, long v) { long r = (a[i] = v); return r; }
    static long dup2X2Return(long[] a, int i, long v) { return a[i] = v; }
    static long dup2X2PostInc(long[] a, int i) { return a[i]++; }
    static int dupX2Byte(byte[] a, int i, int v) { return a[i] = (byte) v; }
    static int dupX2Char(char[] a, int i, int v) { return a[i] = (char) v; }
}
