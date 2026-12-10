// achates-fixture
// source: tricky-source
// feature: AlgoPopNegative
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-popcount@int, tricky:algo-popcount@long, tricky:algo-pop-negative, pitfall:shift-masking@int, pitfall:overflow@int, rule:params-borrowed

package tricky;

// Theorem targets for the population count of negative values (M8-F1). The loops shift with `>>>`, so a negative `x` ends after
// 32 (or 64) steps; Kernighan's loop clears the lowest set bit and ends after as many steps as there are bits set; `popSwar` and
// `popSwarLong` are the parallel bit-count by masks and one multiplication (the multiplication wraps, and `>>> 24` / `>>> 56`
// reads the top byte); `popLib` is `Integer.bitCount`, a row of the JDK table. All of them agree, and for every `x` a negative
// `x` has the sign bit set, so `pop(x) = 1 + pop(x & MAX_VALUE)`. A proof states the agreement of the forms, or the value
// of one against the sum of its bits.
public final class AlgoPopNegative {
    static int popLoop(int x) {
        int c = 0;
        while (x != 0) {
            c += x & 1;
            x >>>= 1;
        }
        return c;
    }
    static int popKernighan(int x) {
        int c = 0;
        while (x != 0) {
            x &= x - 1;
            c++;
        }
        return c;
    }
    static int popSwar(int x) {
        x = x - ((x >>> 1) & 0x55555555);
        x = (x & 0x33333333) + ((x >>> 2) & 0x33333333);
        x = (x + (x >>> 4)) & 0x0f0f0f0f;
        return (x * 0x01010101) >>> 24;
    }
    static int popLib(int x) {
        return Integer.bitCount(x);
    }
    static int popLoopLong(long x) {
        int c = 0;
        while (x != 0) {
            c += (int) (x & 1L);
            x >>>= 1;
        }
        return c;
    }
    static int popKernighanLong(long x) {
        int c = 0;
        while (x != 0) {
            x &= x - 1;
            c++;
        }
        return c;
    }
    static int popSwarLong(long x) {
        x = x - ((x >>> 1) & 0x5555555555555555L);
        x = (x & 0x3333333333333333L) + ((x >>> 2) & 0x3333333333333333L);
        x = (x + (x >>> 4)) & 0x0f0f0f0f0f0f0f0fL;
        return (int) ((x * 0x0101010101010101L) >>> 56);
    }
    static int popArray(int[] a) {
        int c = 0;
        for (int i = 0; i < a.length; i++) {
            c += popKernighan(a[i]);
        }
        return c;
    }
    static int popAgree(int x) {
        return popLoop(x) == popSwar(x) && popSwar(x) == popLib(x) ? 1 : 0;
    }
    static int parity(int x) {
        x ^= x >>> 16;
        x ^= x >>> 8;
        x ^= x >>> 4;
        x ^= x >>> 2;
        x ^= x >>> 1;
        return x & 1;
    }
}
