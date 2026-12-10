// achates-fixture
// source: jvm-spec
// feature: Goto
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: breakOut
// bound: n in -5..2000
// method: backEdge
// bound: n in -5..2000
// method: skipElse
// method: jumpOverChain
// method: nestedGoto
// bound: n in -5..2000
// method: longLoop
// bound: n in -5..2000

package spec;

// `goto` (JVMS 6.5) in its three common forms. `breakOut` is a `while (true)` that ends by `break`: a `goto` back and a
// `goto` out. `backEdge` is a `for` loop, whose back edge is a `goto` (javac) or a test at the bottom (ECJ). `skipElse` is
// an `if`/`else` whose then arm ends with a forward `goto` over the else arm. `jumpOverChain` has an `else if` chain: each
// arm but the last jumps to the end. `nestedGoto` mixes all three (`k` of 0 divides by zero in the remainder). `longLoop`
// adds `long` values. The methods that count to `n` take `n` bounded.
public final class Goto {
    static int breakOut(int n) {
        int i = 0;
        int s = 0;
        while (true) {
            if (i >= n) break;
            s += i * 2 + 1;
            i++;
        }
        return s;
    }
    static int backEdge(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s ^= i;
            s += 3;
        }
        return s;
    }
    static int skipElse(int x) {
        int r;
        if (x > 0) {
            r = x * 2;
        } else {
            r = -x;
        }
        return r + 1;
    }
    static int jumpOverChain(int x) {
        int r;
        if (x < -10) r = 1;
        else if (x < 0) r = 2;
        else if (x == 0) r = 3;
        else if (x < 10) r = 4;
        else r = 5;
        return r * 100 + x;
    }
    static int nestedGoto(int n, int k) {
        int s = 0;
        int i = 0;
        while (true) {
            if (i >= n) break;
            if (i % k == 0) {
                s += 10;
            } else {
                s += 1;
            }
            i++;
        }
        return s;
    }
    static long longLoop(int n) {
        long s = 0L;
        int i = 0;
        while (true) {
            if (i >= n) break;
            s += (long) i * i;
            i++;
        }
        return s;
    }
}
