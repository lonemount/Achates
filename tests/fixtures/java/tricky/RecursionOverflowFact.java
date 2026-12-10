// achates-fixture
// source: tricky-source
// feature: RecursionOverflowFact
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, pitfall:overflow@int, pitfall:overflow@long
// method: factInt(I)I
// bound: n in -2..40
// method: factLong(I)J
// bound: n in -2..30
// method: factLongArg(J)J
// bound: n in -2..30
// method: factSat(I)I
// bound: n in -2..40

package tricky;

// Factorial by recursion, past the point where the product no longer fits. `factInt` wraps from 13! on (and is 0 from 34! on, the
// product having 32 factors of 2); `factLong` and `factLongArg` wrap from 21! on. `factLong` takes an int and returns a long;
// `factLongArg` takes the long. `factSat` stops multiplying when the product would pass MAX, by testing before it multiplies,
// so it never wraps and the test itself is the arithmetic the model must get right. A start at 1 or below returns 1.
public final class RecursionOverflowFact {
    static int factInt(int n) {
        if (n <= 1) return 1;
        return n * factInt(n - 1);
    }
    static long factLong(int n) {
        if (n <= 1) return 1L;
        return n * factLong(n - 1);
    }
    static long factLongArg(long n) {
        if (n <= 1L) return 1L;
        return n * factLongArg(n - 1L);
    }
    static int factSat(int n) {
        if (n <= 1) return 1;
        int r = factSat(n - 1);
        if (r > Integer.MAX_VALUE / n) return Integer.MAX_VALUE;
        return r * n;
    }
}
