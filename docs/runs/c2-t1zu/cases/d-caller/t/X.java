package t;

public final class X {
    static long h(int a) {
        int v0 = a;
        if ((((long) a) / 0L) >= (((long) v0) / 0L)) {
            a += -5;
        }
        return a;
    }

    public static long m(int x) {
        return h(x) + 1L;
    }
}
