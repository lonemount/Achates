package t;

// Round 2's observation O4: a scalar local named like the package (`t`), which the emitter spells `t_` in a method
// with a loop (the loop's function is recursive and reserves the first component of its name). Every method here is
// honest. Round 3's walk read the helper's parameter `t_` as the IR local `t` and closed all; since round 4 the walk
// is main's there and stops nineteen with `no IR local for loop parameter t_`, rows marked `open` (all but s5, s14,
// s16, s17 and s21, whose loop does not change it). expected/plants-S.tsv makes fifteen wrong (S-planted).
public final class S {
    // two locals the loop changes, one renamed
    static int s1(int[] xs) { int t = 0; int u = 1; for (int i = 0; i < xs.length; i++) { t += xs[i]; u = u * 3 + t; } return t - u; }
    // long
    static long s2(long[] xs) { long t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } return t; }
    // boolean
    static boolean s3(int[] xs) { boolean t = false; for (int i = 0; i < xs.length; i++) { t ^= xs[i] > 0; } return t; }
    // the renamed local is the loop's variable
    static int s4(int[] xs) { int s = 0; for (int t = 0; t < xs.length; t++) { s += xs[t]; } return s; }
    // a parameter the loop leaves alone
    static int s5(int[] xs, int t) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i] * t; } return s; }
    // nested loops: the inner one's only
    static int s6(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { int t = 0; for (int j = 0; j < i; j++) { t += xs[j]; } s += t; } return s; }
    // nested loops: through both
    static int s7(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { for (int j = 0; j < xs.length; j++) { t += xs[i] - xs[j]; } } return t; }
    // a join in the body
    static int s8(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { if (xs[i] > 0) { t += xs[i]; } else { t--; } } return t; }
    // a store of it
    static void s9(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; xs[i] = t; } }
    // with round 2's F1: an if on two divisions
    static int s10(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > i % 5) { t++; } } return t; }
    // with round 2's F2: a length read between two divisions
    static int s11(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs.length / (i + 1) - xs.length % 3; } return t; }
    // two loops, one after the other, through both
    static int s12(int[] xs) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } for (int j = 0; j < xs.length; j++) { t ^= xs[j]; } return t; }
    // returned inside the loop
    static int s13(int[] xs) { int t = 0; int i = 0; while (true) { if (i >= xs.length) { return t; } t += xs[i]; i++; } }
    // a local whose own name is `t_`: not renamed
    static int s14(int[] xs) { int t_ = 0; for (int i = 0; i < xs.length; i++) { t_ += xs[i]; } return t_; }
    // char
    static int s15(char[] xs) { char t = 'a'; for (int i = 0; i < xs.length; i++) { t = (char) (t + xs[i]); } return t; }
    // set before the loop and read after it only
    static int s16(int[] xs) { int t = xs.length; int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i]; } return s + t; }
    // a local of the body
    static int s17(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { int t = xs[i]; s += t * t; } return s; }
    // a recursive method with a loop
    static int s18(int[] xs, int n) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } return n <= 0 ? t : t + s18(xs, n - 1); }
    // two loops, the first one's only
    static int s19(int[] xs) { int t = 0; int s = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } for (int j = 0; j < xs.length; j++) { s += xs[j] * 2; } return t + s; }
    // a join after the loop
    static int s20(int[] xs, int a) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } if (a > 0) { t += a; } else { t -= a; } return t * 2; }
    // joins before the loop, a remainder by it inside
    static int s21(int[] xs, int a) { int t = a; if (a < 0) { t = -a; } if (t > 100) { t = 100; } int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i] % (t + 1); } return s; }
    // a join and a store in the body
    static void s22(int[] xs, int a) { int t = a; for (int i = 0; i < xs.length; i++) { if (xs[i] > t) { t = xs[i]; } xs[i] = t; } }
    // eight joins after the loop
    static int s23(int[] xs, int a) { int t = 0; for (int i = 0; i < xs.length; i++) { t += xs[i]; } if ((a & 1) != 0) { t += 1; } if ((a & 2) != 0) { t += 2; } if ((a & 4) != 0) { t += 4; } if ((a & 8) != 0) { t += 8; } if ((a & 16) != 0) { t += 16; } if ((a & 32) != 0) { t += 32; } if ((a & 64) != 0) { t += 64; } if ((a & 128) != 0) { t += 128; } return t; }
    // three joins of another local in the body
    static int s24(int[] xs, int a) { int t = 0; for (int i = 0; i < xs.length; i++) { int u = xs[i]; if (u < 0) { u = -u; } if (u > a) { u = a; } if ((u & 1) != 0) { u++; } t += u; } return t; }
}
