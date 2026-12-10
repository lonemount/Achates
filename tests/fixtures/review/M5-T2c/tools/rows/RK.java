package review.rows;

import java.util.Arrays;

/**
 * Round 4 of M5-T2c: where the two merges meet (docs/notes/m5-t2c-merge-main.md; N17 of the merged-tree check). Extracted constants
 * (L38, ir-spec 2.7; M5-T1a to M5-T1d) passed to the admitted array rows of E2 (7.2), judged by ownership.md 5.2 and section 6
 * (`statics`), through the product's lifter and checker on javac's bytes. Not a fixture: run.sh pins the records (expected/rows.txt).
 * <ul>
 * <li>Reads of a table by a model, a fresh copy of one, and a table passed to a helper whose closure reads no reference static: accepted.
 * <li>Any summary write rooted at a table, directly or through a lifted wrapper, even for zero length or equal positions:
 *   STATIC_ARRAY_WRITE at the call; two rows of one table that may overlap: ALIAS_ARGS too (5.2).
 * <li>A static that is not final: MUTABLE_STATIC at its getstatic (step 1), so the caller is not analysed and its arraycopy does not
 *   link (round 4), while its fill does (E2 1 and 2).
 * </ul>
 */
public final class RK {
    static final int[] T = {1, 2, 3, 4};
    static final long[] L = {5L, 6L, 7L};
    static final byte[] B = {1, 2, 3};
    static final int[][] M = {{1, 2}, {3, 4}};

    public static int[] copyOfT(int n) { return Arrays.copyOf(T, n); }

    public static long[] copyOfL() { return Arrays.copyOf(L, 2); }

    public static void copyOut(int[] dst) { System.arraycopy(T, 0, dst, 0, 2); }

    public static int copyRowOut(int[] dst, int i) { System.arraycopy(M[i], 0, dst, 0, 2); return dst[0]; }

    public static int[] copyToFresh() { int[] c = new int[4]; System.arraycopy(T, 0, c, 0, 4); return c; }

    public static int copyThenWrite(int v) { int[] c = Arrays.copyOf(T, 4); c[0] = v; return c[0] + T[0]; }

    public static int absOfT(int i) { return Math.abs(T[i]); }

    public static void wrapFill(int[] a, int v) { Arrays.fill(a, v); }

    public static int[] copyOfParam(int[] a) { return Arrays.copyOf(a, a.length); }

    public static int callCopyOfParam() { return copyOfParam(T)[0]; }

    public static void fillT(int v) { Arrays.fill(T, v); }

    public static void fillRow(int i) { Arrays.fill(M[i], 0); }

    public static void fillB(byte v) { Arrays.fill(B, v); }

    public static void copyIn(int[] src) { System.arraycopy(src, 0, T, 0, 2); }

    public static void copySelf() { System.arraycopy(T, 0, T, 1, 2); }

    public static void copyZero(int[] src) { System.arraycopy(src, 0, T, 0, 0); }

    public static void copyRows(int i, int j) { System.arraycopy(M[i], 0, M[j], 0, 2); }

    public static void viaLocal(int v) { int[] t = T; Arrays.fill(t, v); }

    public static void callWrap(int v) { wrapFill(T, v); }

    public static void copyU(int[] a) { System.arraycopy(a, 0, RU.U, 0, 1); }

    public static void fillU(int v) { Arrays.fill(RU.U, v); }
}

final class RU {
    static int[] U = {9, 9};
}
