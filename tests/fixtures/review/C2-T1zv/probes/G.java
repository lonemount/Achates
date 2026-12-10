package t;

// Round 2: honest methods of the reference walk (each has an array) with two or more divisions or remainders in one
// statement. The walk binds the model's divisions one after another at the head of the statement that holds them
// (lean/AchatesProof/Tv/ReferenceWalk.lean, `bindDivisions`); in a loop's body the second one stood under the bind
// that takes the loop's result, which round 2 reassociates.
public final class G {
    static int h(int a, int b) { return a - b; }
    // three divisions in one statement of a loop
    static int g1(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 + i / 5 - i % 7; } return s; }
    // long: quotient and remainder of an element
    static long g2(long[] ys) { long s = 0L; for (int i = 0; i < ys.length; i++) { s += ys[i] / 3L - ys[i] % 5L; } return s; }
    // an element as dividend, then as divisor (a zero element throws)
    static int g3(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i] / a - a % xs[i]; } return s; }
    // a store of two divisions of the element it replaces
    static void g4(int[] xs) { for (int i = 0; i < xs.length; i++) { xs[i] = xs[i] / 3 - xs[i] % 3; } }
    // a store of two divisions of locals; the divisor is a local (throws)
    static void g5(int[] xs, int a, int b) { for (int i = 0; i < xs.length; i++) { xs[i] = a / b - a % b; } }
    // nested loops, each operand changed by one of them
    static int g6(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { for (int j = 0; j < i; j++) { s += i / (j + 1) - j % (i + 1); } } return s; }
    // a quotient of an earlier statement, taken again in the loop beside another
    static int g7(int[] xs, int a) { int q = a / 3; int s = q; for (int i = 0; i < xs.length; i++) { s += a / 3 - i / 5; } return s; }
    // one division twice in a statement, and a third
    static int g8(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 * (i / 3) - i / 5; } return s; }
    // a constant as dividend
    static int g9(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += 100 / (i + 1) - 7 % (i + 1); } return s; }
    // nested divisions
    static int g10(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 / 5 - a % (i % 7 + 8); } return s; }
    // a loop's condition with two divisions
    static int g11(int[] xs) { int i = 0; while (i / 3 + i / 5 < xs.length) { i++; } return i; }
    // a divisor that may be zero, under two dividends
    static int g12(int[] xs, int a, int b) { int s = 0; for (int i = 0; i < xs.length; i++) { s += a / b - i / b; } return s; }
    // both branches of an if in the body
    static int g13(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (xs[i] > 0) { s += i / 3 + i / 5; } else { s -= i % 3 + i % 5; } } return s; }
    // two statements of the body, the second dividing the first's result; one after the loop
    static int g14(int[] xs) { int s = 0; int u = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 + i / 5; u += s / 7 - s % 7; } return s / 3 - u / 5; }
    // divisions as the indices of a read and of a store
    static void g15(int[] xs) { for (int i = 0; i < xs.length; i++) { xs[i / 3] = xs[i / 5] + i % 3; } }
    // a call's arguments
    static int g16(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += h(i / 3, i / 5); } return s; }
    // int and long in one statement
    static long g17(int[] xs) { long s = 0L; for (int i = 0; i < xs.length; i++) { s += (long) (i / 3) + ((long) i) / 5L; } return s; }
    // a join between two divisions of the body
    static int g18(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { int t = i > 2 ? i / 5 : i % 5; s += i / 3 - t / 2; } return s; }
    // a compound assignment of an element
    static void g20(int[] xs, int a) { for (int i = 0; i < xs.length; i++) { xs[i] += a / 3 - i % 3; } }
    // the result of one iteration is the dividend of the next
    static int g21(int[] xs, int a) { int q = a; for (int i = 0; i < xs.length; i++) { q = q / 3 + q % 5 + xs[i]; } return q; }
    // no loop: a store, then a return of the stored element divided twice
    static int g23(int[] xs, int a, int b) { xs[0] = a / b - b / a; return xs[0] / 3 + xs[0] % 3; }
    // a return in the body
    static int g19(int[] xs, int a) { for (int i = 0; i < xs.length; i++) { if (xs[i] > a) { return i / 3 + i / 5; } } return 0; }
    // a conditional expression whose condition holds two divisions
    static int g22(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 > i / 5 ? 1 : 2; } return s; }
    // a store whose index is a division and whose value holds two
    static void g24(int[] xs, int a) { for (int i = 0; i < xs.length; i++) { xs[i / 2] = a / 3 - i % 3; } }
    // an element read between two divisions
    static int g25(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += a / 3 + xs[i] - i % 3; } return s; }
    // a switch on two divisions
    static int g26(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { switch (i / 3 + i % 3) { case 0: s += 1; break; case 1: s += 2; break; default: s += 3; } } return s; }
    // no loop: an if's condition with two divisions
    static int g27(int[] xs, int a) { int s = 0; if (a / 3 > a % 5) { s = 1; } return s + xs.length; }
}
