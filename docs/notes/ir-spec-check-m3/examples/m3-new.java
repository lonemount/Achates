package p;

public class A {
    public static int[] make(int n) {
        return new int[n];
    }

    public static int[][] grid(int n, int m) {
        return new int[n][m];
    }

    public static int cell(int[][] g, int i, int j) {
        return g[i][j];
    }

    public static void put(int[][] g, int i, int[] r) {
        g[i] = r;
    }

    public static int[] copy(int[] a) {
        int[] b = new int[a.length];
        for (int i = 0; i < a.length; i++) {
            b[i] = a[i];
        }
        return b;
    }
}
