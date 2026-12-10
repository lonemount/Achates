// achates-fixture
// source: tricky-source
// feature: RecursionDepthCounter
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-bounded, tricky:recursion-direct
// method: countdown(III)I
// bound: n in -3..2000, depth in -2..5, max in -2..100
// method: halvings(II)I
// method: limited(II)I
// bound: n in -3..2000, limit in -2..50
// method: start(II)I
// bound: n in -3..2000, limit in -2..50

package tricky;

// Recursion that carries its own depth and stops at a limit. `countdown` stops at `n <= 0` or at `depth >= max` and returns the
// depth it reached; with `max` at most 100 it is at most 100 deep. `halvings` has no limit and needs none: `n / 2` reaches 0
// for every `n` in at most 32 steps, MIN included. `limited` descends with a counter that starts at the caller's `limit` and
// returns `n` when it is used up; `start` calls it and `halvings`.
public final class RecursionDepthCounter {
    static int countdown(int n, int depth, int max) {
        if (n <= 0 || depth >= max) return depth;
        return countdown(n - 1, depth + 1, max);
    }
    static int halvings(int n, int depth) {
        if (n == 0) return depth;
        return halvings(n / 2, depth + 1);
    }
    static int limited(int n, int limit) {
        if (limit <= 0) return n;
        if (n % 2 == 0) return limited(n / 2, limit - 1) + 1;
        return limited(3 * n + 1, limit - 1) - 1;
    }
    static int start(int n, int limit) { return limited(n, limit) + halvings(n, 0); }
}
