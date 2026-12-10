package t;

// Round 3, findings F3 and F4: honest methods of round 2's observation O4 that the walk of round 3 still stopped, each
// with O4's message `no IR local for loop parameter t_`. With the local named `w` every one closes.
//   F3 (x1 to x5): the join helper of a recursive method takes the renamed local. `recursionJoinPoint` reads the
//     helper's names by `parameterNames`, not by round 3's `loopParameterNames`.
//   F4 (x6 to x9): the renamed local is an array that the loop assigns (to null). `loopParameterNames` gives the
//     IR name to a scalar only (`isScalarLocal`).
// x10 to x14 are the neighbours that closed on the walk of round 3. Round 4: the walk is main's there, x1 to x10 stop
// with that message (rows marked `open`) and x11 to x14 close. repair/ReferenceWalk-round3.patch (on round 3's walk)
// closes x1 to x9. expected/plants-X.tsv makes seven of the models wrong (package X-planted).
public final class X {
    // F3: a join after an if
    static int x1(int[] xs, int i) { if (i >= xs.length) { return 0; } int t = xs[i]; if (t < 0) { t = -t; } return t + x1(xs, i + 1); }
    // F3: the join takes two locals, one renamed
    static int x2(int[] xs, int i, int a) { if (i >= xs.length) { return a; } int t = xs[i]; int u = a; if (t > a) { u = t; } else { t = a; } return x2(xs, i + 1, u) + t; }
    // F3: long, two joins
    static long x3(long[] xs, int i) { long t = 0L; if (i < xs.length) { t = xs[i]; if (t < 0L) { t = -t; } t += x3(xs, i + 1); } return t; }
    // F3: two divisions in the statement before the join
    static long x4(long[] xs, int i) { long t = 0L; if (i < xs.length) { t = xs[i] / 3L - xs[i] % 5L; if (t < 0L) { t = -t; } t += x4(xs, i + 1); } return t; }
    // F3: two divisions in the join's condition
    static int x5(int[] xs, int i, int a) { if (i >= xs.length) { return a; } int t = xs[i]; int u = a; if (t / 2 > a % 7) { u = t; } else { t = a; } return x5(xs, i + 1, u) + t; }
    // F4: a while on the array, set to null in the body
    static int x6(int[] xs) { int[] t = xs; int s = 0; while (t != null) { s += t.length; t = null; } return s; }
    // F4: a for loop, the array tested in the body
    static int x7(int[] xs, int k) { int[] t = xs; int n = 0; for (int i = 0; i < k; i++) { if (t != null) { n += t.length; } t = null; } return n; }
    // F4: a fresh array
    static int x8(int n) { int[] t = new int[3]; int s = 0; for (int i = 0; i < n; i++) { if (t != null) { s += t.length; } t = null; } return s; }
    // F4: an array read before the loop
    static int x9(int[] xs, int n) { int[] t = xs; int s = xs.length; for (int i = 0; i < n; i++) { if (t != null) { s += t.length + i; } t = null; } return s; }
    // closes: a recursive method's loop and join
    static int x10(int[] xs, int n) { int t = 0; for (int i = 0; i < xs.length; i++) { if (xs[i] > n) { t += xs[i]; } } if (n > 0) { t += x10(xs, n - 1); } return t; }
    // closes: two methods that call each other
    static int x11(int[] xs, int i) { int t = 0; if (i < xs.length) { t = xs[i] + x12(xs, i + 1); } return t; }
    static int x12(int[] xs, int i) { int t = 1; if (i < xs.length) { t = xs[i] - x11(xs, i + 1); } return t; }
    // closes: a parameter of a recursive method
    static int x13(int[] xs, int i, int t) { int s = 0; if (i < xs.length) { s = xs[i] * t + x13(xs, i + 1, t); } return s; }
    // closes: a store of two divisions of it
    static int x14(int[] xs, int i) { int t = i; if (i < xs.length) { xs[i] = t / 2 - t % 3; t = x14(xs, i + 1) + 1; } return t; }
}
