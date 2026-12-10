// achates-fixture
// source: promoted:review-M2-T1a
// feature: Loops2
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: threeExits(I)I
// bound: n in -5..80
// method: labeled(II)I
// bound: n in -5..12, m in -5..12
// method: doWhileInFor(I)I
// bound: n in -5..60
// method: whileTrueReturn(I)I
// bound: n in -5..300
// method: bodyIsIf(I)I
// bound: n in -5..60
// method: breakOuterAfterInner(I)I
// bound: n in -5..60
// method: longCounter(J)I
// bound: n in -5..300
// method: switchContinue(I)I
// bound: n in -5..60
// method: continueOuterFromDo(II)I
// bound: n in -5..30, m in -5..30
package review;

// Reviewer fixture (M2-T1a): loops with several exits and jumps that must leave the right loop (docs/ir-spec.md 13.3, 13.4,
// question 1 of the review). threeExits: a `while (true)` with two returns and a break. labeled: three nested loops with
// `continue middle`, `break outer`, `continue outer` from the innermost; javac writes each as a goto to a goto (threading,
// 13.1). doWhileInFor: a test at the bottom inside a loop with the test at the top. whileTrueReturn: a loop no break leaves
// (it cannot complete normally; the method's body ends with it). bodyIsIf: `continue` as the end of an arm. breakOuterAfterInner:
// a break of the outer loop after the inner loop ended (the exit is a labeled child of the outer loop unit). longCounter: the
// test through lcmp. switchContinue: a switch in a loop with continue, break and a fall-through. continueOuterFromDo: a
// `continue outer` from a do/while whose test is at the bottom.
public class Loops2 {
    public static int threeExits(int n) {
        int i = 0;
        while (true) {
            if (i > n) return -1;
            if (i * i > 50) break;
            if (i == 7) return 7;
            i++;
        }
        return i;
    }
    public static int labeled(int n, int m) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            middle:
            for (int j = 0; j < m; j++) {
                for (int k = 0; k < 3; k++) {
                    if (k == j) continue middle;
                    if (i + j + k == 9) break outer;
                    if (j == 2) continue outer;
                    s += k;
                }
                s += 10;
            }
            s += 100;
        }
        return s;
    }
    public static int doWhileInFor(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            int j = i;
            do { s += j; j--; } while (j > 0);
        }
        return s;
    }
    public static int whileTrueReturn(int n) {
        int i = 0;
        while (true) {
            i += 3;
            if (i > n) return i;
        }
    }
    public static int bodyIsIf(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) if (i % 2 == 0) continue; else s += i;
        return s;
    }
    public static int breakOuterAfterInner(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < i; j++) {
                if (j == 3) break;
                s++;
            }
            if (s > 20) break;
        }
        return s;
    }
    public static int longCounter(long n) {
        long i = 0;
        int c = 0;
        while (i < n) { i += 3; c++; }
        return c;
    }
    public static int switchContinue(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i % 4) {
                case 0: continue;
                case 1: s += 1; break;
                case 2: s += 2;
                default: s += 4;
            }
            s++;
        }
        return s;
    }
    public static int continueOuterFromDo(int n, int m) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            int j = m;
            do {
                if (j == i) continue outer;
                s += j;
                j--;
            } while (j > 0);
            s += 1000;
        }
        return s;
    }
}
