// achates-fixture
// source: pitfall
// feature: PitNullNotAssumedLocal
// compilers: javac, ecj
// milestone: M3
// covers: pitfall:null, rule:nonnull-params
// method: viaParam
// verdict: ACCEPT
// evidence: diff+monitor
// method: paramNullTest
// verdict: ACCEPT
// evidence: diff+monitor
// method: reassignedUnconditionally
// verdict: ACCEPT
// evidence: diff+monitor
// method: maybeFromParam
// verdict: ACCEPT
// evidence: diff+monitor
// method: maybeFresh
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: nullTestOfMaybe
// verdict: ACCEPT
// evidence: diff+monitor
// method: nullInLoop
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40

package pitfall;

// The assumption `nonnull(p)` is made for parameters and for what is reachable from them (docs/promise/assumptions.md); it says
// nothing about a *local* that the method made null. The pairs here are the same program twice. `viaParam` indexes the
// parameter, which is non-null by the assumption. `maybeFromParam` copies the parameter into a local and nulls the local on one
// path before the same index: that local is non-null on one path and null on the other (binding `M(P(0))`, `Null ⊔ Ref`, docs/ownership.md
// section 4). The use is the `check.nonnull` that the index needs, and a `check.nonnull` of an `M` is admitted: it refines the local to
// `Ref(P(0))` and the null path throws NullPointerException in the model as on the JVM. So all four methods are accepted (M6-T1e); they
// were NULL_ELEMENTS before. `maybeFresh` and `nullInLoop` make a local null on some path and an array on another (an `if`, a loop that may
// not run), and `nullTestOfMaybe` tests the maybe-null local against null. The maybe-null *return* and the null *store* into a row are the
// refusals that stay (`PitNullDefensiveCopy`, `OwnNullStoreRow`).
// `maybeFresh` and `nullInLoop` allocate with a count from the argument, so the differential run bounds it (docs/fixture-format.md 9.2);
// an unbounded count would draw `MAX` and ask the JVM for an array that no run can hold (the assumption `no_oom` is not this rule's).
public final class PitNullNotAssumedLocal {
    static int viaParam(int[] a) { return a[0]; }
    static int paramNullTest(int[] a) { if (a == null) { return -1; } return a[0]; }
    static int reassignedUnconditionally(int[] a) { int[] t = null; t = a; return t[0]; }
    static int maybeFromParam(int[] a, boolean c) { int[] t = a; if (c) { t = null; } return t[0]; }
    static int maybeFresh(int n) { int[] t = null; if (n > 0) { t = new int[n]; } return t[0]; }
    static int nullTestOfMaybe(int[] a, boolean c) { int[] t = c ? a : null; if (t != null) { return t[0]; } return 0; }
    static int nullInLoop(int n) {
        int[] t = null;
        for (int i = 0; i < n; i++) { t = new int[i + 1]; }
        return t.length;
    }
}
