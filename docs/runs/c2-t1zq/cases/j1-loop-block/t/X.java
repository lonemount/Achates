package t;

public final class X {
    public static int m(int b) {
        int k0 = 0;
        int c = 0;
        do {
            k0 += 1;
            if (k0 > b) {
                c = 1;
            }
        } while (k0 < 14);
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
