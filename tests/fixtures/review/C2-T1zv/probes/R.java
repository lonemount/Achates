package t;

// Round 2, findings F1 and F2: honest methods of the reference walk that the walk of round 2 still stops. After the
// last division of a statement the model's head is left as `bindDivisions` found it, where the walk's entry had
// advanced it (`advanceReads`) before the first one:
//   F1 (r1 to r10): the next operation is the branch of an `if` under the bind that takes the loop's result:
//     `expected the model's branch at this if`;
//   F2 (r11 to r15): a length read stands between two divisions: `no checked model binding for <the second one>`.
// expected/plants-R.tsv makes five of the models wrong (package R-planted).
public final class R {
    // F1: an if's condition in the body, three divisions
    static int r1(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > a % 5 + i % 5) { s++; } } return s; }
    // F1: an if's condition, two divisions
    static int r2(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > i % 5) { s++; } } return s; }
    // F1: the loop's exit test
    static int r3(int[] xs) { int n = xs.length; int i = 0; while (i / 3 + i % 5 < n) { i++; } return i + xs.length; }
    // F1: a break
    static int r4(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 + i / 5 > 7) { break; } s += xs[i]; } return s; }
    // F1: a nested loop's exit test
    static int r5(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { for (int j = 0; j / 3 + j % 3 < i; j++) { s += xs[i]; } } return s; }
    // F1: long, of an element
    static int r6(long[] ys) { int s = 0; for (int i = 0; i < ys.length; i++) { if (ys[i] / 3L > ys[i] % 5L) { s++; } } return s; }
    // F1: a store under the if
    static void r7(int[] xs, int a) { for (int i = 0; i < xs.length; i++) { if (a / 3 != i % 3) { xs[i] = 0; } } }
    // F1: a do-while's condition
    static int r8(int[] xs, int a) { int s = 0; int i = 0; do { if (i >= xs.length) { break; } s += xs[i] / 3 + a / 5; i++; } while (s / 7 + s % 7 < 100); return s; }
    // F1, one division: the base walk stops here with the same message
    static int r9(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > 2) { s++; } } return s; }
    // F1, one division in each of two conditions
    static int r10(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { if (i / 3 > 1 && i % 5 < 3) { s++; } } return s; }
    // F2: an array's length as dividend, twice
    static int r11(int[] xs) { int s = 0; for (int i = 0; i < xs.length; i++) { s += xs.length / (i + 1) - xs.length % 3; } return s; }
    // F2: the second dividend is the length
    static int r12(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += i / 3 - xs.length % 3; } return s; }
    // F2: the length as divisor (an empty array never divides)
    static int r13(int[] xs, int a) { int s = 0; for (int i = 0; i < xs.length; i++) { s += a / xs.length - i % xs.length; } return s; }
    // F2, no loop
    static int r14(int[] xs, int a) { return xs.length / a - xs.length % 3; }
    // F2, no loop: an if's condition, then a return with two
    static int r15(int[] xs, int a) { int s = 0; if (xs.length / 3 > a) { s = 1; } return s + xs.length / 5 + xs.length % 5; }
}
