package p;

public class A {
    public static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }

    public static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    public static void swap(int[] a, int i, int j) {
        int t = a[i];
        a[i] = a[j];
        a[j] = t;
    }

    public static long weigh(long[] a, int n) {
        long s = 0;
        for (int i = 0; i < n; i++) {
            s += a[i] * (i + 1);
        }
        return s;
    }

    public static int zero(int[] a) {
        fill(a, 0);
        return a.length;
    }
}
