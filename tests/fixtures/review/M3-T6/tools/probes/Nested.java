// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Nested
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: NestedDriver#run
// covers: rule:params-borrowed

package probe;

public final class Nested {
    static void outer(int[][] m) { inner(m); }
    static void inner(int[][] m) { m[0] = m[1]; }
}
final class NestedDriver { static void run() { Nested.outer(new int[2][1]); } }
