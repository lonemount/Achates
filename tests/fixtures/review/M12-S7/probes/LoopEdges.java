// source: promoted:review-M12-S7
// feature: LoopEdges
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// method: charEnd
// method: shortEnd
// method: charCount
// bound: k in 0..15
// method: shortCount
// bound: k in 0..15
// method: topWrap
// bound: n in 0..20
// method: bottomWrap
// bound: n in 0..20
// method: charTop
// bound: k in 0..15
// method: nested
// bound: n in -3..12, m in -3..12
// method: step
// method: callBody
// bound: k in 0..15
// method: divBody
// bound: n in -3..40
// method: storeBody
// bound: n in -3..20
// method: late
// bound: k in 0..15
// method: swap
// bound: k in 0..15
// method: whileTrue
// bound: n in -3..20

package review;

// Reviewer fixture (M12-S7, round 1): KtLoopEdges.kt's loops as javac and ecj write them (a counter in an int slot, the test at
// the head or, with ecj, at the foot). `char` is the JVM's own unsigned 16-bit type and `short` its signed twin.
//  - charCount/shortCount, callBody and late take a start `a`, a length `n` and a selector `k`. With k == 0 (one value of the
//    sixteen the header leaves, so that the long rows stay a small part of a deep run) the range ends at the type's last
//    value: from the type's first value it is the whole type, 65536 passes. Otherwise it is a..a + (n & 31): length 1 when
//    the masked n is 0, at most 32 passes, and length 0 when a + n leaves the type (the end wraps to before the start).
//  - topWrap/bottomWrap: the counter overflows at the loop's bound and the wrapped value ends the loop.
//  - charTop: `c <= 65535` holds for every char, so the loop ends only by the break at the last value (k == 0: from any
//    start; otherwise from one of the last 32 values).
//  - nested: two loops, a labelled continue and a labelled break.
//  - callBody: a lifted call per pass; divBody: an ArithmeticException part way; storeBody: an array store per pass, out of
//    bounds part way when the array is shorter than n.
//  - late: twenty locals assigned before the loop, the loop's own two after them.
//  - swap: two locals exchanged per pass through a third (each assignment must replace, not hide, the value before it);
//    n passes with k == 0, n & 31 otherwise.
//  - whileTrue: no test at the head; the body's return ends it.
final class LoopEdges {
    static char charEnd(char a, char n, int k) {
        return k == 0 ? (char) 65535 : (char) (a + (n & 31));
    }

    static short shortEnd(short a, short n, int k) {
        return k == 0 ? Short.MAX_VALUE : (short) (a + (n & 31));
    }

    static int charCount(char a, char n, int k) {
        char b = charEnd(a, n, k);
        int s = 0;
        for (int i = a; i <= b; i++) s++;
        return s;
    }

    static int shortCount(short a, short n, int k) {
        short b = shortEnd(a, n, k);
        int s = 0;
        for (int i = a; i <= b; i++) s++;
        return s;
    }

    static int topWrap(int n) {
        int s = 0;
        for (int i = Integer.MAX_VALUE - n; i > 0; i++) s = s * 31 + i;
        return s;
    }

    static int bottomWrap(int n) {
        int s = 0;
        for (int i = Integer.MIN_VALUE + n; i < 0; i--) s = s * 31 + i;
        return s;
    }

    static int charTop(char n, int k) {
        char a = k == 0 ? n : (char) (65535 - (n & 31));
        int s = 0;
        for (char c = a; c <= 65535; c++) {
            s = s * 31 + c;
            if (c == 65535) break;
        }
        return s;
    }

    static int nested(int n, int m) {
        int c = 0;
        outer:
        for (int i = 0; i <= n; i++) {
            for (int j = 0; j <= m; j++) {
                if (j > i) continue outer;
                if (c > 40) break outer;
                c += i ^ j;
            }
        }
        return c;
    }

    static int step(int x) {
        return x * 31 + 7;
    }

    static int callBody(char a, char n, int k) {
        char b = charEnd(a, n, k);
        int s = 0;
        for (int i = a; i <= b; i++) s = step(s);
        return s;
    }

    static int divBody(int n, int d) {
        int s = 0;
        for (int i = 0; i < n; i++) s += 1000 / (d - i);
        return s;
    }

    static int storeBody(int[] xs, int n) {
        int k = 0;
        for (int i = 0; i < n; i++) {
            xs[i] = k;
            k += 3;
        }
        return k;
    }

    static int late(char a, char n, int k) {
        char b = charEnd(a, n, k);
        int p0 = a + 1, p1 = p0 * 3, p2 = p1 - 5, p3 = p2 ^ 9, p4 = p3 + p0, p5 = p4 * 7, p6 = p5 - p1, p7 = p6 | 2;
        int p8 = p7 + p2, p9 = p8 * 5, q0 = p9 - 1, q1 = q0 * 3, q2 = q1 - 5, q3 = q2 ^ 9, q4 = q3 + q0, q5 = q4 * 7;
        int q6 = q5 - q1, q7 = q6 | 2, q8 = q7 + q2, q9 = q8 * 5;
        int s = q9;
        for (int i = a; i <= b; i++) s = s * 31 + 1;
        return s + p0 + p1 + p2 + p3 + p4 + p5 + p6 + p7 + p8 + p9 + q0 + q1 + q2 + q3 + q4 + q5 + q6 + q7 + q8;
    }

    static int swap(char n, int x, int y, int k) {
        int passes = k == 0 ? n : n & 31;
        for (int i = 0; i < passes; i++) {
            int t = x;
            x = y;
            y = t + i;
        }
        return x * 31 + y;
    }

    static int whileTrue(int n) {
        int i = 0, s = 1;
        while (true) {
            if (i >= n) return s;
            s = s * 3 + i;
            i++;
        }
    }
}
