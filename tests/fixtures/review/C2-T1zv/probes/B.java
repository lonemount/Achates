package t;

// Honest methods with a reference (the reference walk): the same shapes.
public final class B {
    static int b1(int[] xs, int a) { int v = a; return a / 3 - v / 3 + xs.length; }
    static int b2(int[] xs, int a) { int v = a; if (a / 3 >= v / 3) { a = 2; } return a + xs.length; }
    static int b3(int[] xs, int a) { int v = a; int r = a % 3 - v % 3; return r + xs.length; }
    static long b4(int[] xs, int a) { int v = a; return ((long) a) / 0L - ((long) v) / 0L + xs.length; }
    // the copied value is an element
    static int b5(int[] xs) { int v = xs[0]; int w = v; return v / 3 - w / 3; }
    // controls: one local twice; no copy; separate statements; locals only
    static int b6(int[] xs, int a) { return a / 3 - a / 3 + xs.length; }
    static int b7(int[] xs, int a) { int v = a + 1; return a / 3 - v / 3 + xs.length; }
    static int b8(int[] xs, int a) { int v = a; int x = a / 3; int y = v / 3; return x - y + xs.length; }
    static int b9(int[] xs, int a, int b) { int v = a; return a / b - v / b + xs.length; }
    // two reads of one element, no copy
    static int b10(int[] xs) { return xs[0] / 3 - xs[0] / 3; }
    // a loop over the array, the copy made in its body
    static int b11(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { int v = xs[i]; int w = v; s += (v + a) / 3 - (w + a) / 3; } return s; }
    // a join between the copy and the divisions
    static int b12(int[] xs, int a) { int v = a; int r = xs.length > 1 ? a / 3 : v / 3; return r - v / 3 + a / 3; }
    // a quotient stored, then divided again through the copy
    static int b13(int[] xs, int a) { int v = a; xs[0] = a / 3; return xs[0] - v / 3 + a % 3 - v % 3; }
    // long quotient and remainder of a converted value and of its converted copy
    static long b14(long[] ys, int a) { long v = a; ys[0] = ((long) a) / 7L - v / 7L; return ys[0] + ((long) a) % 7L - v % 7L; }
}
