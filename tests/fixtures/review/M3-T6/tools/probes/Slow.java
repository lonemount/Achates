// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Slow
// compilers: javac
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: SlowDriver#run
// covers: rule:params-borrowed

package probe;

// --deep: a witness that does not finish in the 20 s of the build check (docs/fixture-format.md 8, MonitorRun.TIMEOUT_MS) fails,
// and the failure is not stored (docs/notes/evidence.md, "Memo"): a second run takes the 20 s again.
public final class Slow {
    static void rowAlias(int[][] m) { m[0] = m[1]; }
}
final class SlowDriver {
    static void run() { try { Thread.sleep(40_000); } catch (InterruptedException e) { } Slow.rowAlias(new int[2][1]); }
}
