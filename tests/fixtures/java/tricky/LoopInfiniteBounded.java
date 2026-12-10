// achates-fixture
// source: tricky-source
// feature: LoopInfiniteBounded
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-return-exit
// method: countBits
// method: searchDown
// bound: n in 0..3000
// method: firstBitSet
// method: gcdLoop
// method: lastSet

package tricky;

// Loops with no test whose only exit is a `return` in the body: `while (true)` and `for (;;)`. The method has no code after
// the loop (javac and ECJ write none), so the loop is the end of the method. Each loop ends after a bounded number of turns
// for every input, except `searchDown`, which counts down from the bounded `n`.
public final class LoopInfiniteBounded {
    static int countBits(int x) {
        int c = 0;
        while (true) {
            if (x == 0) return c;
            c++;
            x &= x - 1;
        }
    }
    static int searchDown(int n) {
        int i = n;
        for (;;) {
            if (i <= 0) return n - i;
            i -= 5;
        }
    }
    static int firstBitSet(int x) {
        for (int i = 0; ; i++) {
            if ((x >>> i & 1) != 0) return i;
            if (i == 31) return -1;
        }
    }
    static int gcdLoop(int a, int b) {
        for (;;) {
            if (b == 0) return a;
            int t = a % b;
            a = b;
            b = t;
        }
    }
    static long lastSet(long x) {
        int i = 63;
        while (true) {
            if (i < 0) return -1L;
            if ((x >> i & 1L) != 0L) return i;
            i--;
        }
    }
}
