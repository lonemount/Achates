package v;

public final class Ops {
    static void nop(int[] a) { }
    static byte low(int v) { return (byte) v; }
    static int[] mk(int n) { return new int[n]; }
    static int fill9(int[] a) { a[0] = 9; return a.length; }
    static void two(int[] p, int[] q) { p[0] = 1; q[0] = 2; }
    static boolean flip(int[] a) { a[0] = -a[0]; return a[0] > 0; }

    public static int shapes(int n, int v) {
        int[] a = mk(n);
        nop(a);
        int b = low(v);
        fill9(a);
        int f = flip(a) ? 1 : 0;
        return b + f + a[0];
    }

    public static int both(int[][] m) {
        two(m[0], m[1]);
        return m[0][0] + m[1][0];
    }

    public static int tricky(int[][] m, int x) {
        int[] t = m[x & 1];
        x = fill9(t);
        return x;
    }
}
