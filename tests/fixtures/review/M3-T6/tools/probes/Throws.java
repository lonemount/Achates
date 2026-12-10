// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Throws
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: ThrowsDriver#run
// covers: rule:params-borrowed

package probe;

public final class Throws {
    static void storeThrow(int[][] m) { m[0] = m[1]; throw new IllegalStateException("after the store"); }
}
final class ThrowsDriver { static void run() { try { Throws.storeThrow(new int[2][1]); } catch (IllegalStateException e) { } } }
