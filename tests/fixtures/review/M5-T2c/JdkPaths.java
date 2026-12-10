// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkPaths
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: shiftUp([II)V
// method: shiftDown([II)V
// method: viaAlias([II)I
// method: rowSelf([[II)V
// method: rowsDistinct([[JI)V
// method: fillRowThenRead([[II)I
// method: copyThenWrite([I)I
// method: copyIntoCopy([II)[I
// method: fillNarrow([BI)V
// method: fillBool([ZZ)V
// method: fillChar([CI)V
// method: fillShortConst([S)V
// method: boolTernaryFill([ZI)I
// method: nullFillDead(I)I
// method: divBeforeNull(II)I
// method: readBeforeNull([II)I
// method: copyOfNull(I)I
// method: copyOfLen([II)[I
// bound: n in -3..40
// method: copyRowToParam([[I[II)V
package review;

import java.util.Arrays;

// Reviewer fixture (M5-T2c, round 1): calls that E2 of docs/ir-spec.md 7.2 links, judged by the differential (the model against the JVM).
// The equal-path exception of docs/ownership.md 5.2: one array as source and destination of System.arraycopy through one local (shiftUp,
// shiftDown: overlap both ways), through a second local with the same binding (viaAlias: a later read through the first sees the copy),
// and through one row read twice (rowSelf: one path (P0, [0]), the write-back through the row); two constant rows are two paths
// (rowsDistinct). A write of a model through a row leaves an earlier binding of that row usable (fillRowThenRead: the shape a[*] of fill
// covers no path that ends at the row). copyOf's result is fresh at every length (copyThenWrite, copyIntoCopy, copyOfLen). Narrow fill
// arguments that 3.2.3 shows in range: a conversion, a boolean parameter, a constant, a boolean on the stack (boolTernaryFill). The order
// of 7.2: the arguments are evaluated first, so a division or an array read in an argument throws before the null check of the array
// (divBeforeNull, readBeforeNull); a null array throws NullPointerException before copyOf's size check (copyOfNull); a call after a
// guaranteed null failure (nullFillDead). copyRowToParam copies a row into another parameter (disjoint by the manifest's word).
public class JdkPaths {
    public static void shiftUp(int[] a, int n) { System.arraycopy(a, 0, a, 1, n); }
    public static void shiftDown(int[] a, int n) { System.arraycopy(a, 1, a, 0, n); }
    public static int viaAlias(int[] a, int n) { int[] b = a; System.arraycopy(a, 0, b, 1, n); return a.length > 1 ? a[1] : -1; }
    public static void rowSelf(int[][] m, int n) { System.arraycopy(m[0], 0, m[0], 1, n); }
    public static void rowsDistinct(long[][] m, int n) { System.arraycopy(m[0], 0, m[1], 0, n); }
    public static int fillRowThenRead(int[][] m, int v) { int[] r = m[0]; Arrays.fill(m[0], v); return r.length > 0 ? r[0] : -1; }
    public static int copyThenWrite(int[] a) { int[] c = Arrays.copyOf(a, a.length); if (c.length > 0) c[0] = 7; return a.length > 0 ? a[0] : -1; }
    public static int[] copyIntoCopy(int[] a, int k) { int[] c = Arrays.copyOf(a, a.length + 1); System.arraycopy(a, 0, c, 1, k); return c; }
    public static void fillNarrow(byte[] b, int x) { Arrays.fill(b, (byte) x); }
    public static void fillBool(boolean[] z, boolean f) { Arrays.fill(z, f); }
    public static void fillChar(char[] cs, int x) { Arrays.fill(cs, (char) x); }
    public static void fillShortConst(short[] s) { Arrays.fill(s, (short) -2); }
    public static int boolTernaryFill(boolean[] z, int x) { Arrays.fill(z, x > 0); return z.length; }
    public static int nullFillDead(int n) { int[] z = null; Arrays.fill(z, n); return n; }
    public static int divBeforeNull(int x, int y) { int[] z = null; Arrays.fill(z, x / y); return x; }
    public static int readBeforeNull(int[] a, int i) { int[] z = null; Arrays.fill(z, a[i]); return i; }
    public static int copyOfNull(int n) { int[] z = null; int[] c = Arrays.copyOf(z, n); return c.length; }
    public static int[] copyOfLen(int[] a, int n) { return Arrays.copyOf(a, n); }
    public static void copyRowToParam(int[][] m, int[] d, int n) { System.arraycopy(m[0], 0, d, 0, n); }
}
