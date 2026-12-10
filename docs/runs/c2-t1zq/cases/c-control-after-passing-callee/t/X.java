package t;

public final class X {
    static int f(boolean a, int b) {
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
        return k0 + k1 + b;
    }

    static long pa(int a, int b) {
        if ((b <= 0) || (b > 8)) {
            return (long) b;
        }
        return pa(a, b - 1) + (long) a;
    }

    public static int m(int x) {
        f(true, x);
        pa(x, 5);
        return x;
    }
}
