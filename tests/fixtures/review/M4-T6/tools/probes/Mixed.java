// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Mixed
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// covers: rule:statics
// method: both([I)V
// reason: MUTABLE_STATIC, ALIAS_ARGS
// evidence: static-write, monitor
// witness: static-write=MixedDriver#run, monitor=MixedDriver#run
// method: staticOnly([I)V
// reason: MUTABLE_STATIC, ALIAS_ARGS
// evidence: static-write, monitor
// witness: static-write=MixedDriver#run, monitor=MixedDriver#run
// method: argsOnly([I)V
// reason: MUTABLE_STATIC, ALIAS_ARGS
// evidence: static-write, monitor
// witness: static-write=MixedDriver#run, monitor=MixedDriver#run

package probe;

// fixture-format 8: one witness for two kinds runs once per kind, each with that kind's instrumentation, and each kind is judged
// on its own (6.2): both passes both, staticOnly passes static-write alone, argsOnly passes monitor alone.
public final class Mixed {
    static int n;
    static void add(int[] a, int[] b) { a[0] = a[0] + b[0]; }
    static void both(int[] a) { n++; add(a, a); }
    static void staticOnly(int[] a) { n++; }
    static void argsOnly(int[] a) { add(a, a); }
}
final class MixedDriver {
    static void run() { Mixed.both(new int[] {1}); Mixed.staticOnly(new int[] {1}); Mixed.argsOnly(new int[] {1}); }
}
