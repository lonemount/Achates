// achates-fixture
// source: ownership-rule
// feature: OwnCalleeRejected
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: f
// bound: n in -3..40
// covers: rule:null-elements
// method: g
// bound: n in -3..40
// covers: rule:callee-models
// method: h
// bound: n in -3..40
// covers: rule:callee-models

package ownership;

// M6-T1e: a callee whose only refusal was a test of a maybe-null local has a model now (docs/ownership.md section 4, "The two null refinements"; section 8, "Callees"), so its callers have one.
// `f` tests the local that is `Null` or a fresh array before it indexes it: accepted. `g` calls `f` and `h` calls `g`: accepted, with the callees' models behind them.
// The rejected callee of this rule is `OwnCalleeRow`: a refusal that the nullable text keeps.
public final class OwnCalleeRejected {
    static int f(int n) {
        int[] t = null;
        if (n > 0) { t = new int[n]; }
        return t == null ? 0 : t[0];
    }
    static int g(int n) { return f(n) + 1; }
    static int h(int n) { return g(n) * 2; }
}
