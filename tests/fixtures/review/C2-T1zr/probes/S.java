package t;

public class S {
    static int g(int q) { return q + 1; }
    // the rebound b is read after the later loop
    public static int s1(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k0 + k1 + b + c;
    }
    // read inside the later loop, on its first and on every later iteration
    public static int s2(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += b; } while (k1 < 20);
        return k0 + k1 + c;
    }
    // read only on an iteration that a continue has started
    public static int s3(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        while (k1 < 20) { k1 += 1; if (k1 < 5) { continue; } k1 += b; }
        return k0 + k1 + c;
    }
    // read only after the later loop's break
    public static int s4(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        while (true) { k1 += 2; if (k1 > n) { break; } }
        return k0 + k1 + b + c;
    }
    // a recursive method's helper join
    static int s5(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; a = 7; }
        return s5(s0, b - 1) * b + a;
    }
    // a local of a wide type
    public static long s6(long b, int n) {
        long k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1L; }
        long k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k0 + k1 + b + c;
    }
    // the first loop is the diagnosis's backward shape
    public static int s7(int b, int n) {
        int k0 = 0;
        boolean a = false;
        do { k0 += 1; a = k0 >= b; } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return a ? k0 + k1 + b : b;
    }
    // read by a call's argument after the join and a later loop
    public static int s8(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return g(b) + k0 + k1 + c;
    }
    // read by a divisor check: the stale value throws where the bytecode does not
    public static int s9(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return (k0 + k1 + c) / b;
    }
    // a helper join inside a loop block
    public static int s10(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = k0; } k0 += c; } while (k0 < n);
        return k0 + c;
    }
    // b is dead after the join: the planted model reads it all the same
    public static int s11(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k0 + k1 + c;
    }
    // the later loop overwrites b before its exit (finding F1's shape): the planted model reads the entry's b
    public static int s12(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1 + 1; k1 += b; } while (k1 < 20);
        return k0 + k1 + b + c;
    }
    // unplanted beside the plants
    public static int s13(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += b; } while (k1 < 20);
        return k0 + k1 + c;
    }
}
