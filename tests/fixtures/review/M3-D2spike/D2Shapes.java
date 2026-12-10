// achates-fixture
// source: promoted:review-M3-D2spike
// feature: D2Shapes
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: hashSwitchLoop(II)I
// bound: #1 in -5..60
// method: negLongShiftLoop(JI)J
// bound: #1 in -5..60
// method: mutualA(IJ)I
// bound: #1 in -5..60
// method: calleeDividesLoop(II)I
// bound: #0 in -999999..-999940, #1 in -5..60
// method: convLoop(II)I
// bound: #0 in 727379909..727379968, #1 in -5..60
// method: boolDivisorLoop(II)I
// bound: #1 in -5..60
// method: mulConstDivisorLoop(II)I
// bound: #0 in 158267478..158267538, #1 in -5..60
// method: callsALoop(II)I
// bound: #0 in -999990..-999930, #1 in -5..60

// Review M3-D2spike: loops and recursions whose steps the kernel of Lean cannot check when the runtime's operations are
// transparent (docs/notes/emitter-m2.md, item 3): a divisor or a divisor check built from a variable and a large or
// negative constant, in shapes the spike's generators did not make (a hash-sized constant inside a switch, a long shift of a
// negative constant by a variable, a mutual block of four, a callee that divides, conversions and booleans in the divisor,
// a multiplication by a constant, a callee that is itself a loop). Every method ends on both sides within the bounds above (README, "The bounds").
// The package `achates lean` writes (partial_fixpoint, the default) must build against the sealed runtime.
package review;

public class D2Shapes {
    static int hashSwitchLoop(int p, int y) {
        int acc = y;
        for (int i = 0; i < 3; i++) {
            switch (p) {
                case 1000000007: acc = acc / (p - 1); break;
                case -2147483648: acc = acc % (p * 1000000007); break;
                case 2147483647: acc = acc / (p - 1000000007); break;
                default: acc = acc + (p + 1000000); break;
            }
            if (acc == 7) return acc;
        }
        return acc;
    }

    static long negLongShiftLoop(long q, int s) {
        long acc = q;
        for (int i = 0; i < 3; i++) {
            acc = acc / (-1L << s) + (-5L >>> s) - (-5L >> s);
            if (acc == 3L) break;
        }
        return acc;
    }

    static int mutualA(int p, long q) {
        if (p <= 0) return p;
        int r = 7 / (p + -1 + 2);
        return mutualB(r, q);
    }

    static int mutualB(int p, long q) {
        if (q == -5L) return p;
        return mutualC(p, q - 1);
    }

    static int mutualC(int p, long q) {
        long r = q % ((long) (p * 1000000007) + 1000000000000L);
        return mutualD(p, r);
    }

    static int mutualD(int p, long q) {
        if ((int) q < p) return p;
        int s = p % ((int) (q + 1000000000000L) | 1);
        return mutualA(s - 1, q);
    }

    static int divideBy(int x) {
        return 7 / (x + 1000000);
    }

    static int calleeDividesLoop(int p, int y) {
        int r = y;
        while (r > 0) {
            r = r - 1 - divideBy(p + -1);
        }
        return r;
    }

    static int convLoop(int p, int y) {
        int r = y;
        while (r > 0) {
            r = r - 1 + 7 / (int) ((long) p + 1000000000000L);
            if ((long) r + 1000000000000L == 5L) break;
        }
        return r;
    }

    static boolean nonZero(int x) {
        return x != 0;
    }

    static int boolDivisorLoop(int p, int y) {
        int r = y;
        while (r > 0) {
            boolean b = nonZero(p + 1000000);
            r = r - 1 - 7 % (b ? 2 : 1);
        }
        return r;
    }

    static int mulConstDivisorLoop(int p, int y) {
        int r = y;
        while (r > 0) {
            r = r - 1 + 7 / (p * 1000000007 + 1);
        }
        return r;
    }

    static int countTo(int x, int acc) {
        while (acc < x) acc = acc + 1;
        return acc;
    }

    static int callsALoop(int p, int y) {
        int r = y;
        while (r > 0) {
            r = r - 1 - countTo(p + 1000000, p + 999990) + 10;
        }
        return r;
    }
}
