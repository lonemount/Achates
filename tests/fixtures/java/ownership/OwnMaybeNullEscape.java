// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullEscape
// compilers: javac, ecj
// milestone: M6
// method: first
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: sameGroup
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:null-elements
// method: passMaybe
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements
// method: twoLocals
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements
// method: testWrongOne
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements
// method: storeMaybe
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements
// method: returnMaybe
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements

package ownership;

// What the null refinements of docs/ownership.md section 4 do not admit (M6-T1e). A local that may be null (`M`) is admitted at a null test and at
// a `check.nonnull`, and refines the whole copy group of the tested local. It is not admitted as a value at a place that is not a nullable boundary
// (section 5.0): an argument for a parameter that carries no flag, a store into a row, a return that carries no flag. `passMaybe` passes `t` (the
// parameter or `null`) to `first`; `storeMaybe` and `returnMaybe` store and return a local that is a fresh array or `null`. `sameGroup` and `twoLocals`
// differ in one assignment: `u = t` puts `u` in the group of `t`, so the test of `t` refines `u` and `first(u)` is accepted; two separate ternaries
// give `u` and `t` equal bindings and different groups, and "testing one local never refines another just because their bindings look equal".
// `testWrongOne` moves `t` out of the group before the test, so the test of `t` says nothing about `u` (the null arm keeps `u` maybe-null).
public final class OwnMaybeNullEscape {
    static int first(int[] x) { return x[0]; }
    static int sameGroup(int[] a, boolean c) {
        int[] t = c ? a : null;
        int[] u = t;
        if (t != null) { return first(u); }
        return 0;
    }
    static int passMaybe(int[] a, boolean c) { int[] t = c ? a : null; return first(t); }
    static int twoLocals(int[] a, boolean c) {
        int[] t = c ? a : null;
        int[] u = c ? a : null;
        if (t != null) { return first(u); }
        return 0;
    }
    static int testWrongOne(int[] a, boolean c) {
        int[] t = c ? a : null;
        int[] u = t;
        t = null;
        if (t == null) { return first(u); }
        return 0;
    }
    static void storeMaybe(int[][] m, int n) {
        int[] t = null;
        if (n > 0) { t = new int[n]; }
        m[0] = t;
    }
    static int[] returnMaybe(int n) {
        int[] t = null;
        if (n > 0) { t = new int[n]; }
        return t;
    }
}
