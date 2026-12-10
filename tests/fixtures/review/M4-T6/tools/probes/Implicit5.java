// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Implicit5
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: Implicit5Driver#run
// covers: rule:call-sites

package probe;

// The implicit entry (fixture-format 4): both methods are judged with one witness run, as two targets of one session. outer2's call
// passes one array twice to a writer: [5] for outer2. inner2's only call is outer2's, which is inner2's activation and not a call it
// makes: the finding is outer2's alone ("a violation in an activation of another method does not count", 6.2).
public final class Implicit5 {
    static void outer2(int[] a) { inner2(a, a); }
    static void inner2(int[] a, int[] b) { a[0] = b[0] + 1; }
}
final class Implicit5Driver {
    static void run() { Implicit5.outer2(new int[] {1}); }
}
