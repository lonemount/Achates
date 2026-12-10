package t;

public class N {
    static int g(int q) { return q + 1; }
    // nested loops with joins in the inner body, in the outer body and after both
    public static int n1(int b, int n) {
        int s = 0;
        int c = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < 3; j++) {
                if (j > b) { c = j; }
                s += c;
            }
            if (s > 20) { b = 2; }
            s += i;
        }
        if (n > 4) { b = 1; }
        int k = 0;
        do { k += 2; } while (k < 6);
        return s + k + c;
    }
    // a switch's join after a loop block, a loop after it
    public static int n2(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        switch (n) {
            case 0: b = 1; break;
            case 1: b = 2; c = 5; break;
            default: break;
        }
        int k1 = 0;
        do { k1 += c; k1 += 1; } while (k1 < 9);
        return k0 + k1;
    }
    // a labeled block left by a break after a join, then a loop
    public static int n3(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        int r = 0;
        blk: {
            if (n > 0) { b = 1; }
            if (k0 > n) { r = 3; break blk; }
            r = k0 + c;
        }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return r + k1;
    }
    // two joins in a row after a loop block, each rebinding a local; the later loop reads one of them
    public static int n4(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; c = 4; }
        if (n > 1) { b = 2; }
        int k1 = 0;
        do { k1 += c; k1 += 1; } while (k1 < 9);
        return k0 + k1;
    }
    // a recursive method: a helper join, a loop with its own join and a call, the recursive call
    static int n5(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        int k = 0;
        int c = 0;
        do { k += 1; if (k > b) { c = g(k); } k += c; } while (k < 30);
        return n5(s0, b - 1) * k;
    }
    // a join inside a loop whose continuation leaves the loop, a loop after it
    public static int n6(int b, int n) {
        int k = 0;
        int c = 0;
        while (k < n) {
            k += 1;
            if (k > b) {
                if (n > 3) { b = 1; }
                c = k;
                break;
            }
        }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        return k + c + k1;
    }
    // the later loop continues from a nested if; b is read on one path after it
    public static int n7(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        int s = 0;
        while (k1 < 20) {
            k1 += 1;
            if (k1 < 5) { if (k1 != 3) { continue; } s += 1; }
            if (k1 > 15) { s += b; }
        }
        return k0 + s + c;
    }
    // join, loop, join, loop
    public static int n8(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { k1 += 1; } while (k1 < 2);
        if (n > 1) { c = 7; b = 3; }
        int k2 = 0;
        do { k2 += c; k2 += 1; } while (k2 < 9);
        return k0 + k1 + k2;
    }
    // a divisor check on the rebound local inside the later loop
    public static long n9(long b, int n) {
        long k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1L; }
        long k1 = 100;
        do { k1 = k1 / b - 1; } while (k1 > 3);
        return k0 + k1 + c;
    }
    // a for loop left in its middle; b is read only after the break
    public static int n10(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += i;
            if (s > 30) { s += b; break; }
            s += c;
        }
        return s + k0;
    }
    // the later loop overwrites the rebound local on every path; nothing reads it after (dead store kept by javac)
    public static int n11(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        do { b = k1; k1 += b + 1; } while (k1 < 20);
        return k0 + k1 + c;
    }
    // nested later loops: the inner one overwrites b, the outer one reads it after the inner one
    public static int n12(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int s = 0;
        for (int i = 0; i < 3; i++) {
            int j = 0;
            do { b = j + i; j += 1; } while (j < 2);
            s += b;
        }
        return s + k0 + c;
    }
}
