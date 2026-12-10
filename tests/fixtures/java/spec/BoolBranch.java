// achates-fixture
// source: jvm-spec
// feature: BoolBranch
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: pick
// method: pickNot
// method: two
// method: passThroughIf
// method: loopWhile
// bound: n in -5..2000
// method: cmpInt
// method: cmpLong
// method: cmpMixed
// method: rangeCheck
// method: eitherNeg
// method: cond

package spec;

// A `boolean` parameter as the condition of an `if` (`ifeq`/`ifne` on the 0/1 int), of a loop, and of `&&`/`||`; and a `boolean`
// returned from a comparison of each width. `pick` is the plain `if (b)`; `pickNot` tests `!b`; `two` branches on two booleans
// in turn and gives four different results; `loopWhile` repeats while a boolean local holds (bounded by `n`); `cmpInt`,
// `cmpLong` and `cmpMixed` return a comparison as a `boolean`; `rangeCheck` returns a conjunction of two comparisons.
public final class BoolBranch {
    static int pick(boolean b, int x, int y) {
        if (b) return x;
        return y;
    }
    static int pickNot(boolean b, int x, int y) {
        if (!b) return x - 1;
        return y + 1;
    }
    static int two(boolean a, boolean b) {
        if (a) {
            if (b) return 11;
            return 10;
        }
        if (b) return 1;
        return 0;
    }
    static boolean passThroughIf(boolean b) {
        if (b) return true;
        return false;
    }
    static int loopWhile(boolean up, int n) {
        int s = 0;
        boolean go = n > 0;
        int i = 0;
        while (go) {
            s += up ? i : -i;
            i++;
            go = i < n;
        }
        return s;
    }
    static boolean cmpInt(int a, int b) { return a < b; }
    static boolean cmpLong(long a, long b) { return a >= b; }
    static boolean cmpMixed(int a, long b) { return a != b; }
    static boolean rangeCheck(int x, int lo, int hi) { return x >= lo && x < hi; }
    static boolean eitherNeg(int a, int b) { return a < 0 || b < 0; }
    static int cond(boolean b, long x) { return b && x > 0L ? 1 : 2; }
}
