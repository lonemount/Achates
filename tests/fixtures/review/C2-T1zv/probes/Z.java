package t;

// Round 4 (the narrowed change): the division changes that stay (round 1's reuse in the scalar walk, round 2's
// `bindDivisions` with round 3's head advance) in methods where the emitter spells a local `t_` (package `t`, a method
// with a loop) and no loop helper takes it as a parameter that changes. No lookup by the model's name is on these
// paths: every method here is honest and closes. expected/plants-Z.tsv makes five of the models wrong (package
// Z-planted).
public final class Z {
    // F2's shape before the loop, the result in the renamed local, read after the loop
    static int z1(int[] xs, int a) { int t = xs.length / a - xs.length % 3; int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i]; } return s + t; }
    // F1's shape in the body: the renamed local is a parameter the loop leaves alone, a dividend there
    static int z2(int[] xs, int t) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > t % 5 + i % 5) { s++; } } return s; }
    // F2's shape in the body, the renamed parameter the divisor
    static int z3(int[] xs, int t) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs.length / t - xs.length % 3; } return s; }
    // a local of the body takes two divisions, then F1's shape on it
    static int z4(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { int t = xs[i] / 3 - xs[i] % 5; if (t / 2 > t % 7) { s += t; } } return s; }
    // after the loop: an if on two divisions, one of the renamed local
    static int z5(int[] xs, int a) { int t = a; int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i]; } t = s / 3 + t; if (t / 2 > a % 7) { return t; } return s % 5 - t % 3; }
    // the scalar walk: round 1's copy, of the renamed local, after a loop
    static int z6(int n) { int t = n; int s = 0; for (int i = 0; i < n; i++) { s += i; } int u = t; return s / t + s / u; }
    // the scalar walk: round 1's copy in the body, the divisor the renamed parameter
    static int z7(int n, int t) { int s = 1; for (int i = 0; i < n; i++) { int u = i; s += i / t - u % t; } return s; }
}
