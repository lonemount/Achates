// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Recurse
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: RecurseDriver#run
// covers: rule:params-borrowed

package probe;

public final class Recurse {
    static int[] deep(int[][] m, int n) { if (n > 0) return deep(m, n - 1); m[0] = m[1]; return null; }
}
final class RecurseDriver { static void run() { Recurse.deep(new int[2][1], 5); } }
