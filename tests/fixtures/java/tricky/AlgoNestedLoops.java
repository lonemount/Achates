// achates-fixture
// source: tricky-source
// feature: AlgoNestedLoops
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-nested-loops, pitfall:overflow@int, pitfall:overflow@long, rule:params-borrowed
// method: triSum(I)I
// bound: n in 0..300
// method: triSumLong(J)J
// bound: n in 0..300
// method: pairXor([I)I
// method: countPairs([JJ)I
// method: gridMax([II)I
// bound: w in 1..8

package tricky;

// Theorem targets for nested loops with two counters and an accumulator (M8-F1). `triSum` adds `i * j` over the pairs `j < i < n`
// and wraps; `triSumLong` is the same at 64 bits; `pairXor` xors `a[i] + a[j]` over the pairs `i < j` of an array; `countPairs`
// counts the pairs with `a[i] + a[j] == t` (the sum wraps); `gridMax` reads `a` as rows of width `w` and returns the largest row
// sum, 0 for no rows, and does not divide. A proof states the closed form of `triSum` (the wrapped sum of a triangular number
// series) or that the accumulator after the outer loop equals a fold over the pairs.
public final class AlgoNestedLoops {
    static int triSum(int n) {
        int acc = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < i; j++) {
                acc += i * j;
            }
        }
        return acc;
    }
    static long triSumLong(long n) {
        long acc = 0;
        for (long i = 0; i < n; i++) {
            for (long j = 0; j < i; j++) {
                acc += i * j;
            }
        }
        return acc;
    }
    static int pairXor(int[] a) {
        int acc = 0;
        for (int i = 0; i < a.length; i++) {
            for (int j = i + 1; j < a.length; j++) {
                acc ^= a[i] + a[j];
            }
        }
        return acc;
    }
    static int countPairs(long[] a, long t) {
        int c = 0;
        for (int i = 0; i < a.length; i++) {
            for (int j = i + 1; j < a.length; j++) {
                if (a[i] + a[j] == t) {
                    c++;
                }
            }
        }
        return c;
    }
    static int gridMax(int[] a, int w) {
        int best = 0;
        for (int row = 0; row + w <= a.length; row += w) {
            int s = 0;
            for (int k = 0; k < w; k++) {
                s += a[row + k];
            }
            if (row == 0 || s > best) {
                best = s;
            }
        }
        return best;
    }
}
