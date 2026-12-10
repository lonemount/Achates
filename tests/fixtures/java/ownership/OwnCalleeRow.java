// achates-fixture
// source: ownership-rule
// feature: OwnCalleeRow
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// evidence: none
// method: clear
// reason: NULL_ELEMENTS
// covers: rule:null-elements
// method: wrap
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeRow#clear([[I)V
// covers: rule:callee-models
// method: wrapTwice
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeRow#wrap([[I)V
// covers: rule:callee-models

package ownership;

// The rejected callee that stays rejected (M6-T1e): `OwnCalleeRejected`'s `f` is accepted now that a test of a maybe-null local is admitted. `clear` stores `null`
// into a row, which no nullable flag admits (docs/ownership.md section 5.0, "array row"), so it has no model; `wrap` calls it and `wrapTwice` calls `wrap`, and a
// call of a method outside the callable closure is `UNKNOWN_EXTERNAL` with the callee's id (section 8, "Callees").
public final class OwnCalleeRow {
    static void clear(int[][] m) { m[0] = null; }
    static void wrap(int[][] m) { clear(m); }
    static void wrapTwice(int[][] m) { wrap(m); }
}
