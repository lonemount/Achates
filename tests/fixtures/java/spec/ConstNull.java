// achates-fixture
// source: jvm-spec
// feature: ConstNull
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: nullTest
// method: nullNotTest
// method: nullGuard
// method: nullThenFresh
// bound: n in -3..40

package spec;

// aconst_null into an array local, then tested (ifnull / ifnonnull) or overwritten. A local that only ever holds null has the
// verifier type `null` (JVMS 4.10.1.2): the test is decided and the other arm never runs. `nullGuard` has such a dead arm
// that indexes the array; it must be modeled as it stands (docs/ownership.md section 5: a statement in an unreachable state
// is judged by nothing, and the model still agrees with the JVM). `nullThenFresh` replaces the null by a new array, so the
// local is bound to the allocation when it is read.
public final class ConstNull {
    static int nullTest() { int[] t = null; return t == null ? 1 : 0; }
    static int nullNotTest() { int[] t = null; if (t != null) { return 5; } return 6; }
    static int nullGuard(int x) {
        int[] t = null;
        if (t == null) { return x; }
        return t[0] + x;
    }
    static int nullThenFresh(int n) {
        int[] t = null;
        t = new int[n];
        return t.length;
    }
}
