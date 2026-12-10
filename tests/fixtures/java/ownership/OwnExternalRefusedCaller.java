// achates-fixture
// source: ownership-rule
// feature: OwnExternalRefusedCaller
// compilers: javac, ecj
// milestone: M6
// covers: rule:callee-models
// method: syncCopy([I[I)V
// verdict: REJECT
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: floatCopy(F[I[I)V
// verdict: REJECT
// reason: FLOAT:F, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: handlerCopy([I[I)V
// verdict: REJECT
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: syncMixed([I[J)V
// verdict: REJECT
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: syncNested([[I[[I)V
// verdict: REJECT
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: syncNulls()V
// verdict: REJECT
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: syncObject(Z[I[J[I)V
// verdict: REJECT
// reason: MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: mergeLinked(Z[I[J[II)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN
// evidence: none
// method: mergeMixed(Z[I[JI)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: mergeNulls(Z[I[J)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: mergeNested(Z[I[J[[I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// evidence: none
// method: plainCopy([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor

// Callers that are refused for another reason, and what the call of `System.arraycopy` in them is (docs/ir-spec.md 7.2, E2 item 3
// and its second paragraph). The call links only when the lifter has the types of step 3's analysis. A caller that step 1 or step 2
// of section 7 refuses (`synchronized`, a float parameter, an exception table) is not given the analysis, so none of its `arraycopy`
// operands has a type and the call does not link, "whatever its operands": 7.1 gives the caller `UNKNOWN_EXTERNAL` at the call, beside
// the reason that refused it. The first method of each pair of kinds below has operands that would link, so its `UNKNOWN_EXTERNAL`
// is the rule at work and not an effect of the operands:
//   syncCopy, floatCopy, handlerCopy  two `int[]` operands, refused by step 1 (MONITOR, FLOAT:F, EXCEPTION_HANDLER);
//   syncMixed     an `int[]` and a `long[]`; syncNested two `int[][]`; syncNulls both operands `null`; syncObject operands merged to `Object`.
// A caller that only a type row of step 3 refuses has the analysis, and the call is read with it (the same item): operands that
// are `[I` and `[I` link, and the caller has no `UNKNOWN_EXTERNAL` (`mergeLinked`: the `Object o = c ? ia : la` merge is the refusal,
// the copy of `ia` into `dst` links); a merge to `Object`, mixed element types, nested arrays and two `null`s do not link
// (`mergeMixed`, `mergeNulls`, `mergeNested`), so those callers have the type row's `UNSUPPORTED_INSN` and the `UNKNOWN_EXTERNAL`.
// `plainCopy` is the call alone, in a caller nothing refuses.
package ownership;

public final class OwnExternalRefusedCaller {
    static synchronized void syncCopy(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, 1); }

    static void floatCopy(float f, int[] a, int[] b) { System.arraycopy(a, 0, b, 0, 1); }

    static void handlerCopy(int[] a, int[] b) {
        try {
            System.arraycopy(a, 0, b, 0, 1);
        } catch (RuntimeException e) {
            b[0] = 0;
        }
    }

    static synchronized void syncMixed(int[] a, long[] b) { System.arraycopy(a, 0, b, 0, 1); }

    static synchronized void syncNested(int[][] a, int[][] b) { System.arraycopy(a, 0, b, 0, 1); }

    static synchronized void syncNulls() { System.arraycopy(null, 0, null, 0, 0); }

    static synchronized void syncObject(boolean c, int[] ia, long[] la, int[] dst) {
        Object o = c ? ia : la;
        System.arraycopy(o, 0, dst, 0, 1);
    }

    static void mergeLinked(boolean c, int[] ia, long[] la, int[] dst, int n) {
        Object o = c ? ia : la;
        System.arraycopy(ia, 0, dst, 0, n);
        if (o == null) { dst[0] = 0; }
    }

    static void mergeMixed(boolean c, int[] ia, long[] la, int n) {
        Object o = c ? ia : la;
        System.arraycopy(o, 0, ia, 0, n);
    }

    static void mergeNulls(boolean c, int[] ia, long[] la) {
        Object o = c ? ia : la;
        System.arraycopy(null, 0, null, 0, 0);
        if (o == null) { ia[0] = 0; }
    }

    static void mergeNested(boolean c, int[] ia, long[] la, int[][] m) {
        Object o = c ? ia : la;
        System.arraycopy(m, 0, m, 0, 0);
        if (o == null) { ia[0] = 0; }
    }

    static void plainCopy(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
}
