// achates-fixture
// source: tricky-source
// feature: TrickyIncDec
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:inc-dec-value@int, tricky:inc-dec-value@long

package tricky;

// `x++` and `++x` used as values. A post-increment yields the old value, a pre-increment the new one; `x = x++` leaves `x`
// as it was, and `x = x++ + ++x` reads x, adds 1 and stores, adds 1 again, then stores the sum. Chained assignment and a
// compound assignment as a value follow. The bytecode has `iinc` (or `lload; dup2; ladd` on a long) and `dup`/`dup2`, and no
// branch.
public final class TrickyIncDec {
    static int selfInc(int x) { x = x++ + ++x; return x; }
    static int postAsValue(int x) { int y = x++; return y * 1000 + x; }
    static int preAsValue(int x) { int y = ++x; return y * 1000 + x; }
    static int postDec(int x) { int y = x--; return y * 1000 + x; }
    static int preDec(int x) { int y = --x; return y + x; }
    static int mixed(int x) { return x++ * 2 + --x * 3 + x; }
    static int assignInc(int x) { x = x++; return x; }
    static int chainedInc(int x) { int y = x++ + x++ + x++; return y + x; }
    static int overflowInc(int x) { return ++x; }
    static int compoundValue(int x) {
        int y = (x += 3) * 2;
        int z = (x -= 1) + y;
        return z;
    }
    static int multiAssign(int x) {
        int a, b;
        a = b = x++;
        return a + b + x;
    }
    static int namesLikeTemporaries(int a) {
        int s0 = a;
        int t1 = s0++ + s0;
        return t1 * 10 + s0;
    }
    static long longInc(long x) {
        long y = x++;
        long z = ++x;
        return y * 10 + z;
    }
    static long longDec(long x) { long y = x-- - --x; return y; }
}
