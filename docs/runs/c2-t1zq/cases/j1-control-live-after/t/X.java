package t;

public final class X {
    public static int m(boolean a, int b) {
        int k0 = 0;
        do {
            k0 += 1;
            a = k0 >= b;
        } while (k0 < 14);
        if (b > 0) {
            b = 1;
        }
        int k1 = 0;
        do {
            k1 += 1;
        } while (k1 < 2);
        return k0 + k1 + b;
    }
}
