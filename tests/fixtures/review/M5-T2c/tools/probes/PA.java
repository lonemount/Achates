package review.probe;

public class PA {
    // A1: a local that holds only null as the source
    public static int nullLocalSrc(int[] d) { int[] s = null; System.arraycopy(s, 0, d, 0, 0); return d.length; }
    // A2: aconst_null as the source
    public static int nullConstSrc(int[] d) { System.arraycopy(null, 0, d, 0, 0); return d.length; }
    // A3: aconst_null as the destination
    public static int nullConstDst(int[] s) { System.arraycopy(s, 0, null, 0, 0); return s.length; }
    // A4: both null
    public static int bothNull(int n) { System.arraycopy(null, 0, null, 0, n); return n; }
    // A5: a null local declared long[] beside an int[] destination
    public static int nullLongSrc(int[] d) { long[] s = null; System.arraycopy(s, 0, d, 0, 0); return d.length; }
    // A6: boolean[] or byte[] merged as the source, byte[] destination
    public static int zbMerge(boolean[] z, byte[] b, boolean c) { System.arraycopy(c ? z : b, 0, b, 0, 1); return b[0]; }
    // A7: int[] or null merged
    public static int orNull(int[] a, int[] d, boolean c) { int[] x = c ? a : null; System.arraycopy(x, 0, d, 0, 1); return d[0]; }
    // A8: int[][] row or int[] param merged (both [I)
    public static int rowOr(int[][] m, int[] a, boolean c) { System.arraycopy(c ? m[0] : a, 0, a, 1, 1); return a[1]; }
    // A9: a null local used for fill
    public static int nullFill(int n) { int[] z = null; java.util.Arrays.fill(z, n); return n; }
    // A10: null long[] source, null int[] destination: both null entries of different declared types
    public static int nullTwoTypes(int n) { long[] s = null; int[] d = null; System.arraycopy(s, 0, d, 0, n); return n; }
}
