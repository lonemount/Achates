package t;

public final class X {
    public static int m(boolean a, int b) {
        int k0 = 0;
        while (true) {
            k0 += 1;
            if (k0 > 14) {
                break;
            }
            a = k0 >= b;
        }
        if (b > 0) {
            b = 1;
        }
        int k1 = 0;
        do {
            k1 += 1;
        } while (k1 < 2);
        return k0 + k1;
    }
}
