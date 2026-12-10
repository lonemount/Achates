// achates-fixture
// source: promoted:review-M3-T1a
// feature: MergeRefuse
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// evidence: none
// method: dims3(Z[[[I[[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: dims32(Z[[[I[[I)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: serials(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: three(I[[I[[J[[[I)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: nullArm(ZZ[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: elem(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: elemStore(Z[[I[[J)V
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: rowMerge(Z[[I[[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: copied(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: withStrings(Z[[I[Ljava/lang/String;)I
// reason: UNSUPPORTED_TYPE:[Ljava/lang/String;
package review;

import java.io.Serializable;

// Reviewer fixture (M3-T1a, round 2: L12's merge of arrays of arrays, its frame rule, and "a type row is asked before the
// verifier"). Two different arrays of arrays meet on the stack and are stored in an array-typed variable: three
// dimensions as `Object[][]` (the analysis has `[[Ljava/lang/Object;`, javac's frame too), `int[][][]` against `int[][]`,
// a `Serializable[]` variable, three arms, a `null` arm beside the merge (the null is flushed to no variable: the
// successor's type is not a primitive array), the merged array read and written through `o[0]`, a row of a `long[][][]`
// against an `int[][]`, the merged value copied to a second slot, and a `String[]` beside an `int[][]` (step 1 refuses the
// parameter; the type rows are not asked then). Under javac every class here is verified by HotSpot and the join block
// is refused at its `astore` and the variable at its `aload`, as the one-dimensional `merge` of `m3-refused` is. Under
// ECJ 3.46.100 the same methods are the same refusals, on a class that HotSpot REJECTS (ECJ writes `java/io/Serializable`
// for the join and then an array type for the variable; `VerifyError`): L12 asks a type row before the verifier, so a
// refusal that is true of the code is given, and no method of the class is lifted.
public class MergeRefuse {
    public static int dims3(boolean c, int[][][] a, long[][][] b) {
        Object[][] o = c ? a : b;
        return o.length;
    }

    public static int dims32(boolean c, int[][][] a, int[][] b) {
        Object[] o = c ? a : b;
        return o.length;
    }

    public static int serials(boolean c, int[][] a, long[][] b) {
        Serializable[] o = c ? a : b;
        return o.length;
    }

    public static int three(int k, int[][] a, long[][] b, int[][][] d) {
        Object[] o = k == 0 ? a : k == 1 ? b : d;
        return o.length;
    }

    public static int nullArm(boolean c, boolean d, int[][] a, long[][] b) {
        Object[] o = c ? null : d ? a : b;
        return o == null ? 0 : o.length;
    }

    public static int elem(boolean c, int[][] a, long[][] b) {
        Object[] o = c ? a : b;
        return o[0] == null ? 0 : 1;
    }

    public static void elemStore(boolean c, int[][] a, long[][] b) {
        Object[] o = c ? a : b;
        o[0] = null;
    }

    public static int rowMerge(boolean c, int[][] a, long[][][] b) {
        Object[] o = c ? a : b[0];
        return o.length;
    }

    public static int copied(boolean c, int[][] a, long[][] b) {
        Object[] o = c ? a : b;
        Object[] p = o;
        return p == null ? 0 : 1;
    }

    public static int withStrings(boolean c, int[][] a, String[] s) {
        Object[] o = c ? a : s;
        return o.length;
    }
}
