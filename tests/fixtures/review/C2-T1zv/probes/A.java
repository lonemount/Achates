package t;

// Honest scalar methods: divisions whose operands differ by a copied local, in every statement kind.
public final class A {
    static int g(int x, int y) { return x - y; }

    // the copy first, then the original
    static int a1(int a) { int v = a; return v / 3 - a / 3; }
    // long, quotient and remainder, a copy of a copy
    static long a2(long a) { long v = a; long w = v; return v / 5L - w / 5L + w % 5L - a % 5L; }
    // three quotients of one value
    static int a3(int a) { int v = a; int w = v; return a / 3 + v / 3 + w / 3; }
    // a constant dividend, the copy as the divisor (it may be zero)
    static int a4(int a) { int v = a; return 7 / a + 7 / v; }
    // the original assigned again after the copy: two different quotients
    static int a5(int a) { int v = a; a = a + 1; return a / 3 - v / 3; }
    // assigned again, then copied back
    static int a6(int a) { int v = a; a = a + 1; a = v; return a / 3 - v / 3; }
    // a divisor that is the literal zero: both divisions throw
    static int a7(int a) { int v = a; return a / 0 - v / 0; }
    // a local divisor and its copy
    static int a8(int a, int b) { int v = b; return a / b - a / v; }
    // nested divisions
    static int a9(int a) { int v = a; return (a / 3) / 2 - (v / 3) / 2; }
    // a quotient inside the other division's divisor
    static int a10(int a) { int v = a; return a / (v / 3 + 1) - v / (a / 3 + 1); }
    // an if's condition
    static int a11(int a) { int v = a; if (a % 3 >= v % 3) { a = 2; } return a + v; }
    // a loop's condition
    static int a12(int a) { int v = a; int s = 0; while (s < a / 3 + v / 3) { s++; } return s; }
    // an assignment, remainder
    static int a13(int a) { int v = a; int r = a % 3 - v % 3; return r; }
    // a call's arguments
    static int a14(int a) { int v = a; return g(a / 3, v / 3); }
    // a quotient of an earlier statement, with a join between
    static int a15(int a, int b) { int v = a; int x = a / 3; if (b > 0) { x++; } int y = v / 3; return x - y; }
    // a division before a loop, another operation of the same kind inside it
    static int a16(int a, int b) { int q = a / 3; int s = 0; for (int i = 0; i < b; i++) { s += i / 3; } return s + q; }
    // a copy made inside a loop body
    static int a17(int a, int b) { int s = 0; for (int i = 0; i < b; i++) { int j = i; s += (i + a) / 3 - (j + a) / 3; } return s; }
    // the same division before and after a loop
    static int a18(int a, int b) { int x = a / 3; int s = 0; for (int i = 0; i < b; i++) { s += i; } int y = a / 3; return x + y + s; }
    // a conditional expression
    static int a19(int a, int b) { int v = a; int r = (b > 0 ? a / 3 : v / 3) - v / 3; return r; }
    // a conversion on one side, the converted copy on the other
    static long a20(int a) { long v = a; return ((long) a) / 7L - v / 7L; }
    // quotient and remainder of both, variable divisor
    static int a21(int a, int b) { int v = a; return a / b + a % b + v / b + v % b; }
    // a constant divisor and a local that holds it
    static int a22(int a) { int d = 3; return a / d - a / 3; }
    // compound assignments in separate statements
    static int a23(int a) { int v = a; a /= 3; v /= 3; return a - v; }
    // both operands copied
    static int a24(int a, int b) { int x = a; int y = b; return a / b - x / y + a % y - x % b; }
    // a recursive method
    static int a25(int a, int b) { if (b <= 0) { return a; } int v = a; return a25(a / 3 + v / 3, b - 1); }
    // int and long quotients of one value in one statement
    static long a26(int a) { int v = a; long w = v; return (long) (a / 3) + w / 3L - (long) (v / 3) - ((long) a) / 3L; }
    // different quotients of one value: no sharing
    static int a27(int a) { int v = a; return a / 3 - v / 2 + a % 3 - v % 2; }
}
