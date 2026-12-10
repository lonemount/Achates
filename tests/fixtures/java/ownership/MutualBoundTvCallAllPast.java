// achates-fixture
// source: ownership-rule
// feature: MutualBoundTvCallAllPast
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: entry(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, a in -50..50

package ownership;

// A cycle of eight methods of 16 parameters and a ninth, `f8`, with the counter only: 129 in all, one past the validation's limit on the methods of a cycle together (ACCEPT by the checker, no theorem). `entry` is outside the cycle.
public final class MutualBoundTvCallAllPast {
    static int f0(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f1(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f1(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f2(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f2(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f3(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f3(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f4(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f4(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f5(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f5(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f6(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f6(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f7(n - 1, p1 + 1, p2 + 2, p3 + 3, p4 + 4, p5 + 5, p6 + 6, p7 + 7, p8 + 8, p9 + 9, p10 + 10, p11 + 11, p12 + 12, p13 + 13, p14 + 14, p15 + 15);
    }
    static int f7(int n, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15) {
        if (n <= 0) return p1;
        return f8(n - 1);
    }
    static int f8(int n) {
        if (n <= 0) return n;
        return f0(n - 1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15);
    }
    static int entry(int n, int a) {
        return f0(n, a + 1, a + 2, a + 3, a + 4, a + 5, a + 6, a + 7, a + 8, a + 9, a + 10, a + 11, a + 12, a + 13, a + 14, a + 15);
    }
}
