// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Overflow
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OverflowDriver#run
// covers: rule:params-borrowed

package probe;

public final class Overflow {
    static int[] over(int[][] m, int n) { if (n != 0) return over(m, n + 1); m[0] = m[1]; return null; }
}
final class OverflowDriver {
    static void run() {
        try { Overflow.over(new int[2][1], 1); } catch (StackOverflowError e) { }
        Overflow.over(new int[2][1], 0);
    }
}
