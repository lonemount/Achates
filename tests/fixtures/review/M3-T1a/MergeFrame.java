// achates-fixture
// source: promoted:review-M3-T1a
// feature: MergeFrame
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// evidence: none
// method: viaStack(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: viaLocal(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:aload
// method: dims(Z[[I[[[I)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: cloneables(Z[[I[[J)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
package review;

// Reviewer fixture (M3-T1a, question 6 of the review request: L12). Two arrays of arrays with different leaves meet at a
// join and are held as an array of a class. javac and ECJ write the join's type in the StackMapTable as the lub of the two
// (`[Ljava/lang/Object;`, `[Ljava/lang/Cloneable;`), while L12's analysis merges two different array types to the class
// `java/lang/Object`. Under L12 as written ("the frame's type is the analysis' type, or one that the analysis' type is
// assignable to", and a frame array of Object/Cloneable/Serializable is allowed only against an analysis *array* of more
// dimensions) the two disagree, which section 7 calls a failure of the tool, on a class that javac wrote and HotSpot verifies.
// Section 7 says of the type rows: "Each row is a refusal of what the IR cannot say, and none is a failure." The verdict here
// is that refusal: the stack-entry row at the join (`astore`) and the `aload` row, exactly what `merge` of `m3-refused`
// gets for the one-dimensional case (`Object o = c ? a : b`).
public class MergeFrame {
    public static int viaStack(boolean c, int[][] a, long[][] b) {
        Object[] o = c ? a : b;
        return o == null ? 0 : 1;
    }

    public static int viaLocal(boolean c, int[][] a, long[][] b) {
        Object[] o;
        if (c) {
            o = a;
        } else {
            o = b;
        }
        return o == null ? 0 : 1;
    }

    public static int dims(boolean c, int[][] a, int[][][] b) {
        Object[] o = c ? a : b;
        return o == null ? 0 : 1;
    }

    public static int cloneables(boolean c, int[][] a, long[][] b) {
        Cloneable[] o = c ? a : b;
        return o.length;
    }
}
