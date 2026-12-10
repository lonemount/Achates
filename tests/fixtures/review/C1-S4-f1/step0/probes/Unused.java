// review probe of tests/fixtures/review/C1-S4-f1/step0: not a fixture here; probe.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: Unused
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: UnusedDriver#run
// covers: rule:call-sites

package probe;

// Whether check (5) can fire today at a fixture call the checker allows: `put` never touches `a`, so rule 3's independence test
// has no path of `a` for `b[0]` to overlap, and `twice(x)` passes one array under both names. If the checker ACCEPTS `twice`
// (the contradiction line says so) while the monitor credits `checks [5]` to it, a finding at an allowed site is nothing new of
// C1-S4-f1's form; if the checker REJECTS it, every check (5) finding at a fixture call is at an ALIAS_ARGS site today.
public final class Unused {
    static void put(int[] a, int[] b) { b[0] = 7; }

    static void twice(int[] x) { put(x, x); }
}

final class UnusedDriver {
    static void run() {
        int[] x = { 1, 2 };
        Unused.twice(x);
        if (x[0] != 7) { throw new IllegalStateException("twice"); }
    }
}
