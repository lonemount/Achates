// achates-fixture
// source: ownership-rule
// feature: OwnCalleeAfterNpe
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: f
// bound: n in -3..40
// covers: rule:null-elements
// method: afterNpe
// bound: n in -3..40
// covers: rule:callee-models
// method: dead
// bound: n in -3..40
// covers: rule:callee-models
// method: afterNpeGood
// covers: rule:callee-models

package ownership;

// The callees of a method are read from the IR whatever the state at the call (docs/ownership.md section 8, "Callees"; section 5, the
// unreachable state). `afterNpe`: `r[0]` of a null local is a certain NullPointerException (`check.nonnull` of a `Null` leaves the
// unreachable state), so the call that follows runs in no execution, and it is a callee all the same. `dead`: the call is in the arm
// that a parameter assumed non-null never takes. M6-T1e: `f` tests a local that is `Null` or a fresh array before it indexes it
// (section 4, "The two null refinements"), so `f` has a model, and so do `afterNpe` and `dead`: all four methods are accepted.
// The call of a callee that stays rejected is `OwnCalleeRow`'s.

public final class OwnCalleeAfterNpe {
    static int f(int n) {
        int[] t = null;
        if (n > 0) { t = new int[n]; }
        return t == null ? 0 : t[0];
    }
    static int h(int n) { return n + 1; }
    static int afterNpe(int n) { int[] r = null; int v = r[0]; return f(n) + v; }
    static int afterNpeGood(int n) { int[] r = null; int v = r[0]; return h(n) + v; }
    static int dead(int[] a, int n) {
        if (a == null) { return f(n); }
        return a[0];
    }
}
