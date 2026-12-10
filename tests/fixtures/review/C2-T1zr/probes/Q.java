package t;

public class Q {
    // the later loop overwrites b on every path to its exit; b is read after it
    public static int k1(int b, int n) {
        int k0 = 0;
        boolean a = false;
        do { k0 += 1; a = k0 >= b; } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1 + 1; k1 += b; } while (k1 < 20);
        return k0 + k1 + b;
    }
    // control: no loop block before the join
    public static int k2(int b, int n) {
        int k0 = n + 2;
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1 + 1; k1 += b; } while (k1 < 20);
        return k0 + k1 + b;
    }
    // control: the later loop overwrites b on some paths only, so b is live at the join
    public static int k3(int b, int n) {
        int k0 = 0;
        boolean a = false;
        do { k0 += 1; a = k0 >= b; } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { if (k1 > n) { b = k1 + 1; } k1 += 3; } while (k1 < 20);
        return k0 + k1 + b;
    }
    // the forward shape of k1 (J1's forward case: an if in the first loop)
    public static int k4(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1 + 1; k1 += b; } while (k1 < 20);
        return k0 + k1 + b + c;
    }
    // while loop: b overwritten in the body, read after; a zero-trip while keeps b live (control)
    public static int k5(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        while (k1 < n) { b = k1 + 1; k1 += b; }
        return k0 + k1 + b + c;
    }
}
