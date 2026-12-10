// achates-fixture
// source: promoted:review-M3-T1a
// feature: MergeLift
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: unread(Z[[I[[J)I
// bound: c in 0..1
// method: nullOne(Z[[I)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// method: same(Z[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: sameObj(Z[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: rowAndArr(Z[[I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: rowSame(Z[[I[[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: cloneSame(Z[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: serialSame(Z[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: loopSame(I[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T1a, round 2: L12's merge of arrays of arrays and its frame rule). What the merge must NOT refuse:
// a join of two different arrays of arrays whose merged value is never read (`unread`: javac keeps the two stores, so the
// slot is the two locals `o:[[I` and `o_1:[[J`; ECJ drops them), a `null` arm beside one array type held as `Object[]`
// (the analysis keeps `[[I`, the frame says `[Ljava/lang/Object;`), and joins of ONE array type held as `Object[]`,
// `Object`, `Cloneable[]` and `Serializable[]` (javac writes those frame types; the analysis keeps `[[I` and the method
// is lifted with `o:[[I`), through a conditional, a row of a three-dimensional array and a loop.
// Verdicts (M3-T4b review, from docs/ownership.md): the lifter lifts all nine, and the checker accepts `unread` alone. `o` is bound to
// `Ref((P(1))) ⊔ Ref((P(2)))` (two paths) in `same`, `sameObj`, `cloneSame`, `serialSame` and `loopSame` (the loop head joins `a` and
// `b`), to `(P(1)) ⊔ (P(1), 0)` in `rowAndArr` and `(P(1)) ⊔ (P(2), 0)` in `rowSame`; its use (`alen`, or the `nullcmp`) is
// `AMBIGUOUS_PATH` (`merge-paths`). In `nullOne` it is `M((P(1)))`, and the `nullcmp` refines it before the `alen`: accepted (M6-T1a's text, section 4)
// (`null-elements`). In `unread` the merged `o` is never used (section 4: `assign` is not a use). The line numbers of the methods moved
// with this header: the pins of this set (expected/) were written again from the kit.
public class MergeLift {
    public static int unread(boolean c, int[][] a, long[][] b) {
        Object[] o;
        if (c) {
            o = a;
        } else {
            o = b;
        }
        return a.length + b.length;
    }

    public static int nullOne(boolean c, int[][] a) {
        Object[] o = c ? null : a;
        return o == null ? 0 : o.length;
    }

    public static int same(boolean c, int[][] a, int[][] b) {
        Object[] o = c ? a : b;
        return o.length;
    }

    public static int sameObj(boolean c, int[][] a, int[][] b) {
        Object o = c ? a : b;
        return o == null ? 0 : 1;
    }

    public static int rowAndArr(boolean c, int[][] m, int[] a) {
        Object o = c ? m[0] : a;
        return o == null ? 0 : 1;
    }

    public static int rowSame(boolean c, int[][] a, int[][][] b) {
        Object[] o = c ? a : b[0];
        return o.length;
    }

    public static int cloneSame(boolean c, int[][] a, int[][] b) {
        Cloneable[] o = c ? a : b;
        return o.length;
    }

    public static int serialSame(boolean c, int[][] a, int[][] b) {
        java.io.Serializable[] o = c ? a : b;
        return o.length;
    }

    public static int loopSame(int n, int[][] a, int[][] b) {
        Object[] o = a;
        for (int i = 0; i < n; i++) {
            o = b;
        }
        return o.length;
    }
}
