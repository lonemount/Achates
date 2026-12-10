package u;

public final class T {
    int v;
    public T(int v) { this.v = v; }
    public static void bump(T t, int a) {
        int s;
        if (a > 0) s = 1;
        else s = 2;
        t.v = s;
        throw new IllegalStateException();
    }
    public static void spin(int n) {
        int i = 0;
        while (true) {
            if (i > n) throw new IllegalArgumentException();
            i++;
        }
    }
    public static int find(int[] a, int k) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == k) return i;
            if (a[i] < 0) throw new IllegalArgumentException();
        }
        return -1;
    }
}
