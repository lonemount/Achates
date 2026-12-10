// achates-fixture
// source: promoted:review-M2-T3b
// feature: Exits
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: contOuter(II)I
// bound: n in -12..12, m in -12..12
// method: breakTwo(II)I
// bound: n in -12..12, m in -12..12
// method: blockThenLoop(I)I
// bound: n in -12..12
// method: onePath(I)I
// bound: n in -12..12
// method: onlyReturn(I)I
// bound: n in -12..12
// method: longs(JI)Z
// bound: a in -12..12, n in -12..12
// method: switchInLoops(II)I
// bound: n in -12..12, m in -12..12
// method: three(III)I
// bound: a in -12..12, b in -12..12, c in -12..12
// method: doWhile(I)I
// bound: n in -12..12
// method: bothContinue(I)I
// bound: n in -12..12
// method: through(II)I
// bound: n in -12..12, p in -12..12
// method: blockInLoop(I)I
// bound: n in -12..12
package rv;

/**
 * Loops with several exits (docs/ir-spec.md 3.3, 4; docs/naming.md "Control flow"): what a loop function hands back
 * at each exit, which exit the caller goes on with, and the variables that are live across a break or a continue of
 * an outer loop. Every method is judged against the JVM and the interpreter of section 4 on edge and random inputs
 * (the bound keeps the loops short).
 */
public class Exits {
    /** k is written in the inner loop and read only by the update of the outer loop, reached by continue outer. */
    static int contOuter(int n, int m) {
        int s = 0;
        int k = 1;
        outer:
        for (int i = 0; i < n; i = i + k) {
            k = 1;
            for (int j = 0; j < m; j++) {
                k = k + 1;
                if ((i + j) % 3 == 0) continue outer;
                s += j;
            }
            s += 100;
        }
        return s;
    }

    /** A break that leaves two loops; y is written on that path and after the inner loop on the other. */
    static int breakTwo(int n, int m) {
        int x = 0;
        int y = 5;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                x = x + i * j;
                if (x > 50) { y = x; break outer; }
                if (x < -50) break;
            }
            y = y + 1;
        }
        return x * 1000 + y;
    }

    /** A loop that is the last statement of a labeled block: the loop's break and the block's break reach the same code. */
    static int blockThenLoop(int n) {
        int r = 0;
        blk: {
            if (n < 0) { r = 1; break blk; }
            for (int i = 0; i < n; i++) {
                r += i;
                if (r > 20) break blk;
                if (r == 7) break;
            }
        }
        return r;
    }

    /** v is written on one path of the loop only and read after it. */
    static int onePath(int n) {
        int v = 3;
        for (int i = 0; i < n; i++) {
            if (i == 4) v = i;
        }
        return v;
    }

    /** A loop that only a return leaves: its one exit is the return. */
    static int onlyReturn(int n) {
        int i = 0;
        while (true) {
            i += 3;
            if (i > n) return i;
        }
    }

    /** Long variables in the tuple and a boolean result; the return inside the loop and the break both leave it. */
    static boolean longs(long a, int n) {
        long acc = a;
        int i = 0;
        while (i < n) {
            acc = acc * 3 + i;
            if (acc > 1000L) return true;
            if (acc < -1000L) break;
            i++;
        }
        return acc % 2 == 0;
    }

    /** A switch inside the inner loop whose arms continue the outer loop, break it, and return. */
    static int switchInLoops(int n, int m) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                switch ((i * 7 + j * 3 + s) % 5) {
                    case 0: s += 1; break;
                    case 1: s += 2; continue outer;
                    case 2: if (s > 30) return s - 1; break;
                    case 3: s += 4; break outer;
                    default: s -= 2;
                }
                s += j;
            }
            s += 10;
        }
        return s + 1000;
    }

    /** Three nested loops writing the same variables, with breaks and continues to every level. */
    static int three(int a, int b, int c) {
        int w = 0;
        int u = 1;
        L1: for (int i = 0; i < a; i++) {
            L2: for (int j = 0; j < b; j++) {
                for (int k = 0; k < c; k++) {
                    w = w + i + j + k;
                    u = u * 2;
                    if (w % 13 == 0) continue L1;
                    if (w % 11 == 0) continue L2;
                    if (w % 7 == 0) break L1;
                    if (w % 5 == 0) break L2;
                    if (u > 1000) u = 1;
                }
                w = w - u;
            }
            w = w + 1000;
        }
        return w * 10 + u;
    }

    /** The condition reads a variable the body assigns; it is dead after the loop. */
    static int doWhile(int n) {
        int i = n;
        int t;
        do { t = i * 2; i--; } while (t > 4 && i > 0);
        return i;
    }

    /** Both arms of the if continue: the code after the if is never reached and is not written. */
    static int bothContinue(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 2 == 0) { s += i; continue; } else { s -= 1; continue; }
        }
        return s;
    }

    /** A variable live through the loop that the loop does not write, next to one it writes at one exit only. */
    static int through(int n, int p) {
        int q = p * 2;
        int z = 0;
        for (int i = 0; i < n; i++) {
            if (i == p) { z = 9; break; }
            if (i > 6) return q;
        }
        return q + z + p;
    }

    /** A while loop whose body is a block with two breaks of it, then the loop's own break. */
    static int blockInLoop(int n) {
        int r = 0;
        int i = 0;
        while (i < n) {
            b: {
                if (i % 3 == 0) { r += 1; break b; }
                if (i % 3 == 1) { r += 10; break b; }
                r += 100;
            }
            if (r > 500) break;
            i++;
        }
        return r + i;
    }
}
