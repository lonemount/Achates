// achates-fixture
// source: pitfall
// feature: PitNullCompare
// compilers: javac, ecj
// milestone: M3
// covers: pitfall:null, rule:nonnull-params
// method: paramIsNull
// verdict: ACCEPT
// evidence: diff+monitor
// method: bothNull
// verdict: ACCEPT
// evidence: diff+monitor
// method: localKnownNull
// verdict: ACCEPT
// evidence: diff+monitor
// method: localNonNull
// verdict: ACCEPT
// evidence: diff+monitor
// method: reassigned
// verdict: ACCEPT
// evidence: diff+monitor
// method: rowIsNull
// verdict: ACCEPT
// evidence: diff+monitor
// method: maybeLocal
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params, rule:null-elements

package pitfall;

// A comparison with `null` written as `x == null` or `x != null` is `ifnull` or `ifnonnull` on the reference (no `if_acmp`), under
// javac and ECJ. `null == a` is not the same bytecode under both: ECJ writes `ifnonnull`, javac writes `aconst_null; aload;
// if_acmpne`, which is refused (L16), so that method is the javac-only fixture `PitNullFirst`.
// On a parameter the assumption `nonnull` makes the null arm dead in every run, but the test and both arms stay in the
// model. On a local the answer is the local's own: `localKnownNull` is `null` on every path and returns 1, `localNonNull` holds
// a new array on every path and returns its length, `reassigned` nulls a local and then points it at the parameter. `rowIsNull`
// compares a row of an `int[][]` (non-null by the assumption). `maybeLocal` compares a local that is the parameter on one path
// and `null` on the other: the test of a maybe-null binding `M(P(0))` is one of the two uses that section 4 admits ("The two null refinements"),
// so the method is accepted (M6-T1e); before the refinement it was rejected with NULL_ELEMENTS.
public final class PitNullCompare {
    static int paramIsNull(int[] a) { return a == null ? 1 : 0; }
    static boolean bothNull(int[] a, int[] b) { return a == null && b == null; }
    static int localKnownNull() { int[] t = null; return t == null ? 1 : 0; }
    static int localNonNull(int n) { int[] t = new int[n & 7]; return t != null ? t.length : -1; }
    static int reassigned(int[] a) { int[] t = null; t = a; return t == null ? -1 : t.length; }
    static int rowIsNull(int[][] m) { return m.length == 0 ? 0 : (m[0] == null ? -2 : m[0].length); }
    static int maybeLocal(int[] a, boolean c) { int[] t = c ? a : null; return t == null ? 0 : 1; }
}
