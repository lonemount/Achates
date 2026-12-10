// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyMixed
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: sameTypeControl
// method: nullSrcTakesDstType
// method: nullDstTakesSrcType
// method: nullThenRange
// method: intToLong
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: longToInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: byteToBoolean
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: shortToChar
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: charToInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: bothNull
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none

package spec;

// `System.arraycopy` between arrays of two element types, and with a `null` array (docs/ir-spec.md 7.2 E2 item 3). E2 links the call
// only when both operands have the same analysis type, one of `[I`, `[J`, `[B`, `[S`, `[C`, `[Z`: unequal primitive types are
// an `ArrayStoreException` on the pinned JVM and gain no link (docs/naming.md), and `[Z` and `[B` are different. Mixed types are
// `UNKNOWN_EXTERNAL`, whatever the length (`intToLong` ... `shortToChar`). A known `null` takes its type from the other operand, so
// `nullSrcTakesDstType` and `nullDstTakesSrcType` link (and throw `NullPointerException` on every input); with a `null` for both
// operands (`bothNull`) no unique type exists and the call does not link. `nullThenRange` has a null and a bad range: the null wins.
// `sameTypeControl` is the accepted call that the rejected ones differ from in the element types alone.
public final class JdkArraycopyMixed {
    static void sameTypeControl(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
    static void intToLong(int[] a, long[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
    static void longToInt(long[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
    static void byteToBoolean(byte[] a, boolean[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
    static void shortToChar(short[] a, char[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
    static void charToInt(char[] a, int[] b) { System.arraycopy(a, 0, b, 0, 0); }
    static void nullSrcTakesDstType(long[] b) { System.arraycopy(null, 0, b, 0, 1); }
    static void nullDstTakesSrcType(char[] a) { System.arraycopy(a, 0, null, 0, 1); }
    static void nullThenRange(short[] a) { System.arraycopy(a, -1, null, -1, -1); }
    static void bothNull() { System.arraycopy(null, 0, null, 0, 0); }
}
