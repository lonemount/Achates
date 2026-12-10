package t;

// Honest scalar methods: recorded quotients around calls of mutually recursive methods, a constant table, and narrowing
// conversions of the copy.
public final class D {
    static final int[] T = {7, 3, 5};

    static int d1(int a, int b) { if (b <= 0) { return a; } int x = a + 1; int v = x; int q = x / 3; return d2(q - v / 3 + a, b - 1) + q; }
    static int d2(int a, int b) { if (b <= 0) { return a; } int y = a + 2; int w = y; return d1(y / 3 + w / 3, b - 1) + w % 3 - y % 3; }
    // a constant table read twice, and a copy of an entry
    static int d3(int a) { int v = T[1]; int w = v; return a / v - a / w + T[2] % 3 - T[2] % 3; }
    // narrowing conversions of the value and of the copy
    static int d4(int a) { int v = a; return ((byte) a) / 3 - ((byte) v) / 3 + ((short) v) % 3 - ((char) a) % 3; }
    // the copy converted to long, the quotient converted back
    static int d5(int a) { long v = a; int w = (int) v; return (int) (v / 3L) - a / 3 + w / 3; }
    // a boolean from two quotients, returned
    static boolean d6(int a, int b) { int v = a; return a / 3 == v / 3 && b % 3 != a % 3; }
    // the divisor is a quotient of the copy
    static int d7(int a, int b) { int v = b; int d = b / 3; return a / d - a / (v / 3); }
}
