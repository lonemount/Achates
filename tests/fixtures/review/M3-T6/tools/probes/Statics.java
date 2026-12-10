// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Statics
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: StaticsDriver#run
// covers: rule:params-borrowed

package probe;

public final class Statics {
    static int[] cache;
    static void keep(int[] a) { cache = a; }
    static int[] id(int[] a) { return a; }
    static int[] fresh(int n) { return new int[n]; }
}
final class StaticsDriver { static void run() { Statics.keep(new int[3]); Statics.id(new int[3]); Statics.fresh(3); } }
