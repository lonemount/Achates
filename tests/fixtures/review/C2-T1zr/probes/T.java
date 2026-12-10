package t;

public class T {
    // J1 shape; the later loop is the method's last statement and returns from inside
    public static int t1(int b) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (b > 0) { b = 1; }
        int k1 = 0;
        while (true) { k1 += 1; if (k1 >= 2) { return k0 + k1 + c; } }
    }
    // J2 shape; the helper join is followed by a last loop that returns from inside
    static int t2(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        while (true) { k += 2; if (k > b) { return t2(s0, b - 1) * k; } }
    }
    // control of t1: a loop with an exit, then the return
    public static int t3(int b) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (b > 0) { b = 1; }
        int k1 = 0;
        while (true) { k1 += 1; if (k1 >= 2) { break; } }
        return k0 + k1 + c;
    }
    // control of t2
    static int t4(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        while (true) { k += 2; if (k > b) { break; } }
        return t4(s0, b - 1) * k;
    }
    // a for loop with a return inside and a throw after it
    public static int t5(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        for (int i = 0; i < n; i++) { if (i * i > k0) { return i + c; } }
        throw new IllegalStateException();
    }
    // two returns inside the last loop
    public static int t6(int b) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (b > 0) { b = 1; }
        int k1 = 0;
        while (true) {
            k1 += 1;
            if (k1 >= 2) { return k0 + k1 + c; }
            if (k1 + k0 < 0) { return 7; }
        }
    }
    static int t7(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        while (true) {
            k += 2;
            if (k > b) { return t7(s0, b - 1) * k; }
            if (k < 0) { return 7; }
        }
    }
}
