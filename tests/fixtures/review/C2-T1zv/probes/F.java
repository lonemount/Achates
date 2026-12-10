package t;

// Observation O1 of round 1, a case of this set since round 2, which repairs it: the reference walk
// (lean/AchatesProof/Tv/ReferenceWalk.lean) stopped at a loop body's statement that holds two different divisions,
// with `no checked model binding for <the second operation>`, under ecj and javac. No copy is needed, so it is not
// class D. f2 is the shrunk case. "stopped" below: on the walk before round 2 (`362287563`); every method closes now.
public final class F {
    // stopped: quotient and remainder
    static int f1(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - i % 3; } return s; }
    // stopped: two quotients (the shrunk case)
    static int f2(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 + i / 5; } return s; }
    // stopped: operands the loop does not change
    static int f3(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += a / 3 - a % 3; } return s; }
    // closes: no loop
    static int f4(int[] xs, int a) { return a / 3 - a % 3 + xs.length; }
    // closes: one division a statement
    static int f5(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { int q = i / 3; int r = i % 3; s += q - r; } return s; }
    // closes: no reference (the scalar walk)
    static int f6(int n, int a) { int s = 0; for (int i = 0; i < n; i++) { s += i / 3 - i % 3; } return s; }
    // stopped: the loop reads no array
    static int f7(int[] xs, int a) { int n = xs.length; int s = 0; for (int i = 0; i < n; i++) { s += i / 3 - i % 3; } return s; }
    // stopped: two remainders
    static int f8(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i % 3 - i % 5; } return s; }
    // stopped: remainder first
    static int f9(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i % 3 - i / 3; } return s; }
    // stopped: long
    static long f10(int[] xs, long a) { long s = 0L; for (int i = 0; i < xs.length; i++) { s += a / 3L - (a + s) % 3L; } return s; }
}
