// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Innocent
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: InnocentDriver#run
// covers: rule:params-borrowed

package probe;

public final class Innocent {
    static int reads(int[][] m) { return m[0][0]; }
    static int two(int[][] a, int[][] b) { return a[0][0] + b[0][0]; }
    static int viaPre(int[][] m) { return m[1][0]; }
}
final class Pre { static int alias(int[][] m) { m[0] = m[1]; return Innocent.viaPre(m); } }
final class InnocentDriver {
    static void run() {
        int[][] m = new int[2][1]; m[0] = m[1]; Innocent.reads(m);
        int[][] n = new int[2][1]; Innocent.two(n, n);
        Pre.alias(new int[2][1]);
    }
}
