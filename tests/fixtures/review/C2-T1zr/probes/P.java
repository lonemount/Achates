package t;

public class P {
    public static long h1(long b) {
        long k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (b > 0) { b = 1; }
        long k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k0 + k1;
    }
    public static int h2(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += b; } while (k1 < 20);
        return k0 + k1;
    }
    public static int h3(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1 + 1; k1 += b; } while (k1 < 20);
        return k0 + k1;
    }
    public static int h4(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        while (k1 < 20) { k1 += 1; if (k1 < 5) { continue; } k1 += b; }
        return k0 + k1;
    }
    public static int h5(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        while (true) { k1 += 2; if (k1 > n) { break; } }
        return k0 + k1 + b;
    }
    public static int h6(int b, int n) {
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; if (k1 > 3) { b = k1; } } while (k1 < n);
        return k1 + b;
    }
    public static int h7(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < 3; j++) {
                if (j > i) { continue outer; }
                s += j;
                if (s > 50) { break outer; }
            }
            s += b;
        }
        return s + k0;
    }
    public static int h8(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int dead = b;
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k0 + k1;
    }
    public static int h9(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; c = b; } while (k1 < 2);
        return k0 + k1;
    }
    public static int h10(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; if (k1 > n) { b = 3; } } while (k1 < 9);
        return k0 + k1;
    }
    public static int h11(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; if (k1 > n) { b = 3; } else { b = 4; } k1 += b; } while (k1 < 9);
        return k0 + k1;
    }
}
