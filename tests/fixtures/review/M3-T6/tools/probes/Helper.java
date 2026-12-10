// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Helper
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: HelperDriver#run
// covers: rule:params-borrowed

package probe;

public final class Helper {
    static void rowAlias(int[][] m) { m[0] = m[1]; }
    static void twice(int[][] m) { m[0] = m[1]; }
}
final class Help { static void call(int[][] m) { Helper.rowAlias(m); } }
final class HelperDriver { static void run() { Help.call(new int[2][1]); Helper.twice(new int[2][1]); Helper.twice(new int[2][1]); } }
