// achates-fixture
// source: ownership-rule
// feature: OwnCalleeMaybe
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// evidence: none
// method: mk
// reason: NULL_ELEMENTS
// covers: rule:null-elements
// method: useMk
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeMaybe#mk(I)[I
// covers: rule:callee-models
// method: useMkTwice
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeMaybe#useMk(I)I
// covers: rule:callee-models

package ownership;

// A callee that stays outside the callable closure because of a maybe-null *value* (M6-T1e), where `OwnCalleeRow`'s callee stores a certain `null` and
// `OwnCalleeRejected`'s `f` only tests its maybe-null local. `mk` returns a local that is `null` or a fresh array: at the `return` the local is the join of `Null`
// and `Ref((A(s)))`, a maybe-null binding with a path, and a return that carries no `nullable` flag does not admit it (docs/ownership.md section 4, "Uses";
// section 5.0, "return where the method `ret` is `nullable`"; section 11 example 6). So `mk` has no model, `useMk` calls it and `useMkTwice` calls `useMk`:
// a call of a method outside the callable closure is `UNKNOWN_EXTERNAL` with the callee's id (section 8, "Callees"). `useMk` itself has no other reason: the
// result of an unflagged callee is `Ref((A(s)))`, and `t[0]` follows its `check.nonnull`.
public final class OwnCalleeMaybe {
    static int[] mk(int n) {
        int[] r = null;
        if (n > 0) { r = new int[n]; }
        return r;
    }
    static int useMk(int n) { int[] t = mk(n); return t[0]; }
    static int useMkTwice(int n) { return useMk(n) + 1; }
}
