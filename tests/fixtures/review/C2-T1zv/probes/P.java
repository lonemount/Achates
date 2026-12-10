package t;

// Methods whose models expected/plants-P.tsv makes wrong: each plant turns a division of `b` (or of another value) into
// one of the copy `v`, which the walk shares with the first quotient; the method's own division then has no quotient.
public final class P {
    static int g(int x, int y) { return x - y; }

    static int p1(int a, int b) { int v = a; return a / 3 - b / 3 + v; }
    static int p2(int a, int b) { int v = a; if (a % 3 >= b % 3) { a = 2; } return a + v; }
    static int p3(int a, int b) { int v = a; int s = 0; while (s < a / 3 + b / 3) { s++; } return s + v; }
    static int p4(int a, int b) { int v = a; int r = a / 3 - b / 3; return r + v; }
    static int p5(int a, int b) { int v = a; return g(a / 3, b / 3) + v; }
    static int p6(int a) { int v = a; a = a + 1; return a / 3 - v / 3; }
    static int p7(int a, int b, int c) { return a / b - a / c; }
    static long p8(long a, long b) { long v = a; return a / 5L - b % 5L + v; }
    static int p9(int a, int b) { int v = a; int x = a / 3; if (b > 0) { x++; } int y = b / 3; return x - y + v; }
    static int p10(int a, int b) { int v = a; return (a / 3) / 2 - (b / 3) / 2 + v; }
    static int p11(int a, int b) { int v = a; return a / v - a / b; }
    static int p12(int a, int b) { int s = 0; for (int i = 0; i < b; i++) { int j = i; s += (i + a) / 3 - (i + b) / 3 + j; } return s; }
    // unplanted control
    static int p13(int a, int b) { int v = a; return a / 3 - b / 3 + v / 3; }
}
