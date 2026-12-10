package t;

public final class X {
    static int r(int a, int b) {
        if ((b <= 0) || (b > 8)) {
            return (a | 3);
        }
        return (r((((b + a) > a) ? a : 9057), (b - 1)) * b);
    }
}
