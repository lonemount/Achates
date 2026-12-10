// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Uncalled
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: UncalledDriver#run
// covers: rule:params-borrowed

package probe;

public final class Uncalled {
    static void called(int[][] m) { m[0] = m[1]; }
    static void never(int[][] m) { m[0] = m[1]; }
}
final class UncalledDriver { static void run() { Uncalled.called(new int[2][1]); } }
