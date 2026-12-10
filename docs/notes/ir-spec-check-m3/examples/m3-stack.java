package p;

public class A {
    public static int assign(int[] a, int i, int v) {
        return a[i] = v;
    }

    public static long assignLong(long[] a, int i, long v) {
        return a[i] = v;
    }

    public static void add(int[] a, int i, int x) {
        a[i] += x;
    }

    public static int post(int[] a, int i) {
        return a[i]++;
    }

    public static long postLong(long[] a, int i) {
        return a[i]++;
    }

    public static int[] row(int[][] g, int i, int[] r) {
        return g[i] = r;
    }
}
