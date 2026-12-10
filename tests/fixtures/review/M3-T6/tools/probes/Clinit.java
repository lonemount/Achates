// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Clinit
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ClinitDriver#run
// covers: rule:params-borrowed

package probe;

public final class Clinit {
    static int[][] S = mk(new int[2][1]);
    static int[][] mk(int[][] m) { m[0] = m[1]; return m; }
}
final class ClinitDriver { static void run() { if (Clinit.S.length != 2) throw new AssertionError(); } }
