package t;

// Round 2: methods of the reference walk whose models expected/plants-Q.tsv makes wrong (package Q-planted), each in a
// statement with two divisions; q14 is not planted and closes. Unplanted (package Q) every one closes.
public final class Q {
    // the second quotient's use takes the first's binding
    static int q1(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - i / 5; } return s; }
    // the two divisions in the other order, their uses unchanged
    static int q2(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - i / 7; } return s; }
    // a remainder made a quotient
    static int q3(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - i % 5; } return s; }
    // the second divisor is the first's
    static int q4(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - i / 9; } return s; }
    // the model divides a local the loop leaves alone where the method divides the loop's variable
    static int q5(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - a / 5; } return s; }
    // the model takes again a quotient bound before the loop
    static int q6(int[] xs, int a) { int q = a / 3; int s = q; for (int i = 0; i < xs.length; i++) { s += (a + i) / 3 - i / 5; } return s; }
    // long: quotient and remainder exchanged
    static long q7(long[] ys) { long s = 0L; for (int i = 0; i < ys.length; i++) { s += ys[i] / 3L - ys[i] % 3L; } return s; }
    // a stored value: the remainder's operands exchanged
    static void q8(int[] xs, int a, int b) { for (int i = 0; i < xs.length; i++) { xs[i] = a / b - a % b; } }
    // the check of the divisor made on the dividend
    static int q9(int[] xs, int a, int b) { int s = 0; for (int i = 0; i < xs.length; i++) { s += a / b - i % b; } return s; }
    // nested loops: the inner statement divides the outer variable
    static int q10(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { for (int j = 0; j < i; j++) { s += j / 3 - i / 5; } } return s; }
    // the model divides the index where the method divides the element
    static int q11(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs[i] / 3 - xs[i] % 5; } return s; }
    // a store's index is the other quotient
    static void q12(int[] xs) { for (int i = 0; i < xs.length; i++) { xs[i / 3] = i / 5 - i % 3; } }
    // the dividend of every iteration but the first is the last one's result: the model divides the first's
    static int q13(int[] xs, int a) { int q = a; for (int i = 0; i < xs.length; i++) { q = q / 3 + q % 5 + a; } return q; }
    // constants as dividends: the remainder takes the quotient's dividend
    static int q15(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += 100 / (i + 1) - 7 % (i + 1); } return s; }
    // not planted
    static int q14(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - a % 5; } return s; }
}
