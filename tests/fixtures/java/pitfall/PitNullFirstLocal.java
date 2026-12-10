// achates-fixture
// source: pitfall
// feature: PitNullFirstLocal
// compilers: javac, ecj
// milestone: M4
// covers: pitfall:null
// method: eqLocal
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:identity
// method: neLocal
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:identity
// method: rowsLocal
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:identity
// method: twoLocals
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:identity
// method: maybeLocal
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PitNullFirstLocalDriver#run
// covers: pitfall:null, rule:identity

package pitfall;

// A comparison with a local that holds only `null`. `int[] t = null; t == a` is `aconst_null; astore t; ...; aload t; aload a;
// if_acmpne` under both compilers: the comparison is of two references to the instruction, and what makes it a comparison with
// `null` is the verifier's type of the slot `t`, which is `null` on every path (docs/ir-spec.md L22, "Null entries": an `aload`
// of such a slot is a null entry). L37 sorts an `if_acmpeq` or `if_acmpne` one of whose operands is a null entry into the
// `nullcmp` of the other: `isnull` for `eq`, `notnull` for `ne`; two null entries give the `nullcmp` of a `const null`. So
// `eqLocal`, `neLocal` (the other branch, `if_acmpeq`), `rowsLocal` (an `int[][]`) and `twoLocals` (both operands locals that
// hold `null`) are accepted: the parameter is never `null` by `nonnull(p)`, so the answer is 0 for `==` and 1 for `!=`, and
// `twoLocals` is always 1.
// `maybeLocal` is the near miss: `t = c ? b : null` holds `null` on one path and an array on the other, so the verifier's type of
// `t` at the comparison is `[I` and the operand is no null entry; `t == a` is the identity of two references, `IDENTITY`
// (L37), with the evidence `shared-vs-copied`: with `c` true, the same array for `a` and `b` gives 1 and a copy gives 0.
public final class PitNullFirstLocal {
    static int eqLocal(int[] a) {
        int[] t = null;
        return t == a ? 1 : 0;
    }

    static int neLocal(int[] a) {
        int[] t = null;
        return t != a ? 1 : 0;
    }

    static int rowsLocal(int[][] m) {
        int[][] t = null;
        return t == m ? 1 : 0;
    }

    static int twoLocals() {
        int[] t = null;
        int[] s = null;
        return t == s ? 1 : 0;
    }

    static int maybeLocal(int[] a, int[] b, boolean c) {
        int[] t = c ? b : null;
        return t == a ? 1 : 0;
    }
}

final class PitNullFirstLocalDriver {
    static int run(boolean shared) {
        int[] a = new int[] { 1, 2 };
        int[] b = shared ? a : new int[] { 1, 2 };
        return PitNullFirstLocal.maybeLocal(a, b, true);
    }
}
