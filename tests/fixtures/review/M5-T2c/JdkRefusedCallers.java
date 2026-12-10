// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkRefusedCallers
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: syncCopy([I[II)I
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// method: floatCopy([I[IF)I
// reason: FLOAT, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// method: handlerCopy([I[II)I
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// method: floatFill([IF)I
// reason: FLOAT
package review;

import java.util.Arrays;

// Reviewer fixture (M5-T2c, round 1, F2; brought to round 4's closed form in the reviewer's step before round 4): a caller that step 1
// or 2 of docs/ir-spec.md section 7 refuses for a reason of its own, with a System.arraycopy of two int[] parameters. L12 (round 4):
// "A method that step 1 or step 2 refuses is not analysed"; 7.2 E2 3 (round 4): "no operand of an arraycopy in it has an analysis
// type, so the call does not link, whatever its operands, and 7.1 gives the caller UNKNOWN_EXTERNAL at it". So each part's reasons
// are its own, MONITOR (syncCopy, synchronized), FLOAT (floatCopy) or EXCEPTION_HANDLER (handlerCopy), and UNKNOWN_EXTERNAL with the
// call's id as its detail (run.sh section 8 also checks, against javap, that it is at the invokestatic, once). floatFill is the
// control: a fill and Math.abs, which E2 links by their rows with no analysis type (E2 1 and 2, L19 (a) to (c)), in a FLOAT caller:
// FLOAT alone. Round 1 read E2 3 without the closed form (the analysis types of a refused caller are [I and [I, the call links); the
// person's fourth round chose the closed form instead (decision "M5-T2c, the person's fourth round and the closed form").
public class JdkRefusedCallers {
    public static synchronized int syncCopy(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); return n; }
    public static int floatCopy(int[] a, int[] b, float x) { System.arraycopy(a, 0, b, 0, 1); return (int) x; }
    public static int handlerCopy(int[] a, int[] b, int n) {
        try { System.arraycopy(a, 0, b, 0, n); return n; } catch (IndexOutOfBoundsException e) { return -1; }
    }
    public static int floatFill(int[] a, float x) { Arrays.fill(a, Math.abs((int) x)); return a.length; }
}
