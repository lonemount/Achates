package p;

public class A {
    public static int objs(int n) {
        Object[] a = new Object[n];
        return a.length;
    }

    public static int rows(int n) {
        int[][] m = new int[n][];
        return m.length;
    }

    public static double first(double[] a) {
        return a[0];
    }

    public static int same(int[] a, int[] b) {
        return a == b ? 1 : 0;
    }

    public static int text(String s) {
        return 1;
    }

    public static int merge(boolean c, int[] a, long[] b) {
        Object o = c ? a : b;
        return o == null ? 0 : 1;
    }

    public static int reuse(int n) {
        {
            int[] a = new int[2];
            a = null;
        }
        {
            long[] b = new long[2];
            b[0] = n;
            return (int) b[0];
        }
    }

    public static void upcast(int[][] m, long[] r) {
        Object[] o = m;
        o[0] = r;
    }
}
