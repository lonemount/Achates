package t;

public final class X {
    static int r(int a, int b) {
        if (b <= 0) {
            return b;
        }
        int s1 = 3;
        if (b != 5) {
            s1 = a;
        }
        int s0 = 9057;
        if (b > s1) {
            s0 = a;
        }
        return r(s0, b - 1) * b;
    }
}
