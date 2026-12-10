package t;

public class R {
    static int g(int q) { return q + 1; }
    static int r1(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        return r1(s0, b - 1) * b;
    }
    static int r2(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        do { k += 2; } while (k < b);
        return r2(s0, b - 1) * k;
    }
    static int r3(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; a = 7; }
        return r3(s0, b - 1) * b + a;
    }
    static int r4(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; a = 7; }
        return r4(s0, b - 1) * b;
    }
    static long r5(long a, long b) {
        if (b <= 0) { return b; }
        long s1 = 3;
        if (b != 5) { s1 = a; }
        long s0 = 9057;
        if (b > s1) { s0 = a; }
        return r5(s0, b - 1) * b;
    }
    static int r6(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int dead = a;
        return r6(s0, b - 1) * b;
    }
    static int r7(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int q = s1 / b;
        return r7(s0, b - 1) * b + g(q);
    }
    static int pa(int a, int b) {
        if (b <= 0) { return a; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        return pb(s0, b - 1) + b;
    }
    static int pb(int a, int b) {
        if (b <= 0) { return a; }
        int s1 = 4;
        if (b != 7) { s1 = a; }
        int s0 = 11;
        if (b > s1) { s0 = a; }
        return pa(s0, b - 1) - b;
    }
    static int r8(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        do { k += 2; if (k > 9) { a = k; } } while (k < b);
        return r8(s0, b - 1) * k;
    }
}
