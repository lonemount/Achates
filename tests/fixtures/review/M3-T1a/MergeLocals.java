// achates-fixture
// source: promoted:review-M3-T1a
// feature: MergeLocals
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// evidence: none
// method: loop(I[[I[[J)I
// reason: UNSUPPORTED_INSN:aload
// method: loopRead(I[[I[[J)I
// reason: UNSUPPORTED_INSN:aload
// method: viaSwitch(I[[I[[J[[I)I
// reason: UNSUPPORTED_INSN:aload
// method: asObject(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
package review;

// Reviewer fixture (M3-T1a, round 2: L12's merge of arrays of arrays, the type rows of section 7). Two different arrays
// of arrays meet in a slot, through a loop header (the back edge brings the `long[][]`), a `switch` with three arms, or
// on the stack and then in an `Object` variable: every class here is verified by HotSpot under javac AND under ECJ (ECJ
// writes `java/lang/Object` or the slot's own join for these; the stack joins into an array-typed variable, which ECJ
// writes frames HotSpot rejects for, are in MergeRefuse.java). The `aload` of the merged slot is refused (its type is
// `[Ljava/lang/Object;`, another reference), and nothing fails.
public class MergeLocals {
    public static int loop(int n, int[][] a, long[][] b) {
        Object[] o = a;
        for (int i = 0; i < n; i++) {
            o = b;
        }
        return o.length;
    }

    public static int loopRead(int n, int[][] a, long[][] b) {
        Object[] o = a;
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += o.length;
            o = b;
        }
        return s;
    }

    public static int viaSwitch(int k, int[][] a, long[][] b, int[][] d) {
        Object[] o;
        switch (k) {
            case 0: o = a; break;
            case 1: o = b; break;
            default: o = d;
        }
        return o.length;
    }

    public static int asObject(boolean c, int[][] a, long[][] b) {
        Object o = c ? a : b;
        return o == null ? 0 : 1;
    }
}
