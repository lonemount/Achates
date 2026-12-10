package review.probe;

public class PB {
    public static int mixed(int[] a, long[] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }
    public static int nested(int[][] a, int[][] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }
    public static int zb(boolean[] z, byte[] b, int n) { System.arraycopy(z, 0, b, 0, n); return n; }
    public static int nestedToFlat(int[][] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }
    public static int nullAndLong(long[] b, int n) { System.arraycopy(null, 0, b, 0, n); return n; }
    public static int mixedThenOk(int[] a, long[] b, int[] c, int n) { System.arraycopy(a, 0, c, 0, n); System.arraycopy(a, 0, b, 0, n); return n; }
    public static int fillRange(int[] a, int n) { java.util.Arrays.fill(a, 0, n, 7); return n; }
    public static long[] copyLong(long[] a, int n) { return java.util.Arrays.copyOf(a, n); }
    public static int[] copyOfRange(int[] a, int n) { return java.util.Arrays.copyOfRange(a, 0, n); }
    public static int sumUnlisted(int a, int b) { return Integer.sum(a, b); }
    public static int strictAbs(int a) { return StrictMath.abs(a); }
    public static int absExact(int a) { return Math.absExact(a); }
}
