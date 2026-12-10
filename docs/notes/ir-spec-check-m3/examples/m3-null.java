package p;

public class A {
    public static int pick(int[] a, int n) {
        int[] t = null;
        if (n > 0) {
            t = a;
        }
        return t == null ? -1 : t[0];
    }

    public static int onlyNull(int x) {
        int[] a = null;
        return a[x];
    }

    public static int[] none() {
        return null;
    }

    public static void clear(int[][] g, int i) {
        g[i] = null;
    }

    public static int len(int[] a) {
        if (a == null) {
            return -1;
        }
        return a.length;
    }
}
