package t;

public class D {
    // a recursive method with two helper joins: the plant is in the first helper, before its jump to the second
    static int d1(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        return d1(s0, b - 1) * b;
    }
    // a loop block with two helper joins: the plant is in the first helper, before its jump to the second
    public static int d2(int b, int n) {
        int k0 = 0;
        int c = 0;
        int e = 0;
        do {
            k0 += 1;
            if (k0 > b) { c = k0; }
            k0 += c;
            if (k0 > n) { e = c; }
            k0 += e;
        } while (k0 < 40);
        return k0 + c + e;
    }
    // unplanted beside them
    static int d3(int a, int b) {
        if (b <= 0) { return b; }
        int s1 = 3;
        if (b != 5) { s1 = a; }
        int s0 = 9057;
        if (b > s1) { s0 = a; }
        return d3(s0, b - 1) * b;
    }
    // a loop block with two helper joins inside a recursive method: the plant is in the loop's first helper
    static int d4(int b, int n) {
        if (n <= 0) { return b; }
        int k0 = 0;
        int c = 0;
        int e = 0;
        do {
            k0 += 1;
            if (k0 > b) { c = k0; }
            k0 += c;
            if (k0 > n) { e = c; }
            k0 += e;
        } while (k0 < 40);
        return d4(k0 + c + e, n - 1);
    }
}
