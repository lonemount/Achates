// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Instance
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package probe;

public final class Instance {
    int base;
    Instance() { }
    int inc(int a) { return a + base; }
}
