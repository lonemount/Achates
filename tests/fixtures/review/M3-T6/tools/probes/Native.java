// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Native
// compilers: javac
// milestone: M3
// verdict: REJECT
// reason: UNSUPPORTED_INSN
// evidence: none
// covers: rule:params-borrowed

package probe;

public final class Native {
    static native int nat(int a);
}
