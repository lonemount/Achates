package t;

// Honest scalar methods: a recorded quotient with loops, joins and generalized locals around it, and a method with a
// real number of divisions.
public final class C {
    static int g(int x, int y) { return x - y; }

    // a quotient of a local bound mid-method, then a loop that divides
    static int c1(int a, int b) { int x = a + 1; int q = x / 3; int s = 0; for (int i = 0; i < b; i++) { s += i / 3; } return s + q; }
    // two loops in a row, a quotient of a local between them
    static int c2(int a, int b) {
        int s = 0;
        for (int i = 0; i < b; i++) { s += i / 3; }
        int t = s + 1; int q = t / 5;
        for (int j = 0; j < a; j++) { int k = j; s += j / 3 - k / 3 + q; }
        return s;
    }
    // nested loops, a quotient in the outer body
    static int c3(int a, int b) {
        int s = 0;
        for (int i = 0; i < b; i++) {
            int t = i + a; int u = t; int q = t / 3;
            for (int j = 0; j < a; j++) { s += j / 3 + q - u / 3; }
        }
        return s;
    }
    // a quotient in a loop body, then one after the loop
    static int c4(int a, int b) { int s = 0; for (int i = 0; i < b; i++) { int t = i + 1; s += t / 3; } int u = s + a; int w = u; return u / 3 - w / 3; }
    // a join before the loop, both arms divide
    static int c5(int a, int b) {
        int x = a + 1; int y = x; int q; int s = 0;
        if (b > 0) { q = x / 3; } else { q = y / 3 + x / 5; }
        for (int i = 0; i < b; i++) { s += i / 3 + i / 5 + x / 3 - y / 3; }
        return s + q;
    }
    // a do-while whose body and exit read the copy
    static int c6(int a, int b) { int x = a | 1; int y = x; int s = 0; do { s += s / x - s / y + 1; } while (s < b); return s / y - s / x; }
    // a break out of the loop on a quotient
    static int c7(int a, int b) { int s = 0; while (true) { int t = s + a; int u = t; if (t / 3 > b - u / 3) { break; } s += (t % 3) + (u % 3) + 1; } return s; }
    // a labeled continue, the copy made in the outer body
    static int c8(int a, int b) {
        int s = 0;
        outer:
        for (int i = 0; i < b; i++) {
            int v = i;
            for (int j = 0; j < a; j++) { if ((i + j) / 3 == (v + j) / 3 + 1) { continue outer; } s += j % 3; }
        }
        return s;
    }
    // a call in a loop, quotients as its arguments
    static int c9(int a, int b) { int s = 0; for (int i = 0; i < b; i++) { int j = i; s += g(i / 3, j / 3) + g(a / 3, i % 3); } return s; }
    // long loop
    static long c10(long a, int b) { long s = 0L; long v = a; for (int i = 0; i < b; i++) { long w = s; s += (s + a) / 7L - (w + v) / 7L + 1L; } return s; }
    // more than eight local steps before the copy
    static int c11(int a, int b) {
        int x1 = a + 1; int x2 = x1 + b; int x3 = x2 * 2; int x4 = x3 - a; int x5 = x4 ^ b; int x6 = x5 + 3; int x7 = x6 - 1;
        int x8 = x7 + x1; int x9 = x8 + 1; int v = x9;
        return x9 / 3 - v / 3 + x9 % 3 - v % 3;
    }
    // the copy assigned in both arms of an if: a join's parameter, no copy any more
    static int c12(int a, int b) { int v; if (b > 0) { v = a; } else { v = a; } return a / 3 - v / 3; }
    // a switch around the divisions
    static int c13(int a, int b) {
        int v = a; int r;
        switch (b) { case 0: r = a / 3 - v / 3; break; case 1: r = v % 3; break; default: r = a % 3 + v / 3; }
        return r + a / 3 - v % 3;
    }
    // sixty divisions in one method (the most in real code is 64), every second statement through a copy
    static int c14(int a, int b) {
        int s = a; int r = 0; int t = 0;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 3 - s / 3;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 5 - s / 5;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 7 - s / 7;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 9 - s / 9;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 11 - s / 11;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 13 - s / 13;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 15 - s / 15;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 17 - s / 17;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 19 - s / 19;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 21 - s / 21;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 23 - s / 23;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 25 - s / 25;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 27 - s / 27;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 29 - s / 29;
        s += a; r ^= s / b + s % b;
        t = s; r += t / 31 - s / 31;
        return r + t;
    }
}
