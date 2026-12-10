// achates-fixture
// source: tricky-source
// feature: NestedLoopsTwoBreaks
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-break, tricky:switch-in-loop, tricky:loop-two-breaks
// method: twoBreaksFor
// bound: n in -3..60, m in -3..60
// method: twoBreaksWhile
// bound: n in -3..60, m in -3..60
// method: threeLevels
// bound: n in -3..25, m in -3..25
// method: twoInts
// bound: n in -3..2000
// method: twoIntsParam
// bound: n in -3..2000
// method: twoLongs
// bound: n in -3..2000
// method: twoLongsParam
// bound: n in -3..2000
// method: switchThenRead
// bound: n in -3..2000
// method: whileSwitchThenRead
// bound: n in -3..2000

package tricky;

// Three places of the structurer's and the emitter's output that no other fixture has (`mutation/catalog.toml`: `ir-break-outer`,
// `lean-tuple-swap`, `ir-fallthrough-break`).
// 1. An inner loop with two `break`s of its own inside an outer loop, and a statement after the inner loop (`s += 100`) that
//    runs for each exit of the inner loop, so that a `break` that left the outer loop instead would lose it and the later turns.
//    `twoBreaksFor`, `twoBreaksWhile` (the inner loop is a `while (true)`) and `threeLevels` (the innermost loop has two breaks and two
//    loops around it).
// 2. A loop that leaves two `int` locals, and one that leaves two `long` locals, with values that differ, read after the loop by
//    an expression that is not symmetric in them (`a * 3 - b`). The `*Param` forms take the start values from parameters.
// 3. A `switch` in a loop whose arms end with `break`, followed by a statement of the loop body that reads what the arm wrote.
//    `switchThenRead` is a `for` loop, `whileSwitchThenRead` a `while`.
// Every method counts to a parameter, so each is bounded (`n` and `m` at most 60 for the nested loops).
public final class NestedLoopsTwoBreaks {
    static int twoBreaksFor(int n, int m) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                if (j == 5) break;
                if (i + j == 7) break;
                s += 1;
            }
            s += 100;
        }
        return s;
    }
    static int twoBreaksWhile(int n, int m) {
        int s = 0;
        int i = 0;
        while (i < n) {
            int j = 0;
            while (true) {
                if (j >= m) break;
                if (i * j == 12) break;
                s += j;
                j++;
            }
            s = s * 2 + j;
            i++;
        }
        return s;
    }
    static int threeLevels(int n, int m) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                for (int k = 0; k < 20; k++) {
                    if (k == i) break;
                    if (k == j + 3) break;
                    s += 1;
                }
                s += 10;
            }
            s += 1000;
        }
        return s;
    }
    static int twoInts(int n) {
        int a = 1;
        int b = 100;
        for (int i = 0; i < n; i++) {
            a += i;
            b -= 2;
        }
        return a * 3 - b;
    }
    static int twoIntsParam(int a0, int b0, int n) {
        int a = a0;
        int b = b0;
        int i = 0;
        while (i < n) {
            a = a * 3 + 1;
            b = b - a;
            i++;
        }
        return a * 5 - b;
    }
    static long twoLongs(int n) {
        long a = 5L;
        long b = 1L << 40;
        for (int i = 0; i < n; i++) {
            a += (long) i * i;
            b ^= a;
        }
        return a * 3L - b;
    }
    static long twoLongsParam(long a0, long b0, int n) {
        long a = a0;
        long b = b0;
        int i = 0;
        while (i < n) {
            a = a * 3L + 1L;
            b = b - a;
            i++;
        }
        return a * 5L - b;
    }
    static int switchThenRead(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            int t;
            switch (i & 3) {
                case 0: t = 5; break;
                case 1: t = 7; break;
                case 2: t = 11; break;
                default: t = 1;
            }
            s += t * (i + 1);
        }
        return s;
    }
    static int whileSwitchThenRead(int n) {
        int s = 0;
        int i = 0;
        int t = 0;
        while (i < n) {
            switch (i % 3) {
                case 0: t = t + 2; break;
                case 1: t = t * 3; break;
                default: t = -t;
            }
            s += t;
            i++;
        }
        return s;
    }
}
