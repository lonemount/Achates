// achates-fixture
// source: promoted:review-M3-T1a
// feature: Refusals
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// evidence: none
// method: strArr([Ljava/lang/String;)I
// reason: UNSUPPORTED_TYPE:[Ljava/lang/String;
// method: objArr(I)I
// reason: NULL_ELEMENTS
// method: strMulti(I)I
// reason: UNSUPPORTED_TYPE:[[Ljava/lang/String;
// method: floats(I)[F
// reason: FLOAT:[F, FLOAT:newarray
// method: dblMulti(I)I
// reason: NULL_ELEMENTS
// method: fewer(II)I
// reason: NULL_ELEMENTS
// method: ident([I[I)I
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: RefusalsDriver#run
// method: cast(Ljava/lang/Object;)I
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// method: strRow([Ljava/lang/String;I)I
// reason: UNSUPPORTED_TYPE:[Ljava/lang/String;
// method: upcastSelf([[I)V
// reason: UNSUPPORTED_INSN:aastore
// method: identNull([I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: objLocal(Z[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: c in 0..1
// method: objFromNull(Z[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: c in 0..1
// method: objFromNullUnused(Z[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: c in 0..1
// method: upcastRow([[I)I
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M3-T1a, section 7 and "where to push" 5 and 6). What the rows of section 7 refuse, with their spelling (`FLOAT:[F` beside `FLOAT:newarray`; `NULL_ELEMENTS` for `anewarray` of a class, of `double[]` and of `int[]`, and for a `multianewarray` with fewer counts than dimensions;
// `UNSUPPORTED_TYPE` with the array descriptor; `if_acmpne`, `IDENTITY` from M4 (L37: two arrays, no `null`; RefusalsDriver passes one array twice or a copy, M4-T2a step 3); `checkcast`, a type row from M4 (L36), which `cast` no longer shows beside its `Object` parameter (step 3 is not asked after step 1);
// a `String` row; an `aastore` of a reference that is not of the element type), and what they do not: a variable declared `Object` or `Object[]` that only ever holds `null` or one array type is lifted at that type (L12: the frame may be less precise than the analysis).
// `objFromNull` is lifted and accepted (M6-T1a's text, section 4): `o` is `M((P(1)))` at the `nullcmp`, which refines it and reports nothing; in `objFromNullUnused` nothing uses `o`.
public class Refusals {
    public static int strArr(String[] s) {
        return s.length;
    }

    public static int objArr(int n) {
        Object[] o = new Object[n];
        return o.length;
    }

    public static int strMulti(int n) {
        String[][] s = new String[n][n];
        return s.length;
    }

    public static float[] floats(int n) {
        return new float[n];
    }

    public static int dblMulti(int n) {
        double[][] d = new double[n][];
        return d.length;
    }

    public static int fewer(int n, int m) {
        int[][][] x = new int[n][m][];
        return x.length;
    }

    public static int ident(int[] a, int[] b) {
        return a == b ? 1 : 0;
    }

    public static int identNull(int[] a) {
        return a != null ? 1 : 0;
    }

    public static int cast(Object o) {
        return ((int[]) o).length;
    }

    public static int objLocal(boolean c, int[] a) {
        Object o = a;
        return o == null ? 0 : 1;
    }

    public static int objFromNull(boolean c, int[] a) {
        Object o = null;
        if (c) {
            o = a;
        }
        return o == null ? 0 : 1;
    }

    public static int objFromNullUnused(boolean c, int[] a) {
        Object o = null;
        if (c) {
            o = a;
        }
        return 1;
    }

    public static int upcastRow(int[][] m) {
        Object[] o = m;
        return o.length;
    }

    public static void upcastSelf(int[][] m) {
        Object[] o = m;
        o[0] = o;
    }

    public static int strRow(String[] s, int i) {
        String x = s[i];
        return 1;
    }
}

final class RefusalsDriver {
    static int run(boolean shared) {
        int[] a = { 1, 2 };
        int[] b = shared ? a : a.clone();
        return Refusals.ident(a, b);
    }
}
