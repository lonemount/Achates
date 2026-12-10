// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Threaded
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ThreadedDriver#run
// covers: rule:params-borrowed

package probe;

public final class Threaded {
    static void rowAlias(int[][] m) { m[0] = m[1]; }
}
final class ThreadedDriver {
    static void run() {
        Thread t = new Thread(() -> Threaded.rowAlias(new int[2][1]));
        t.start();
        try { t.join(); } catch (InterruptedException e) { throw new AssertionError(e); }
    }
}
