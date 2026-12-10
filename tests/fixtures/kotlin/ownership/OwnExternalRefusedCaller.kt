// achates-fixture
// source: ownership-rule
// feature: OwnExternalRefusedCaller
// compilers: kotlinc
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

// Twin of the Java file.
// Callers that are refused for another reason, and what the call of `System.arraycopy` in them is (docs/ir-spec.md 7.2, E2 item 3
// and its second paragraph). The call links only when the lifter has the types of step 3's analysis. A caller that step 1 or step 2
// of section 7 refuses (`synchronized`, a float parameter, an exception table) is not given the analysis, so none of its `arraycopy`
// operands has a type and the call does not link, "whatever its operands": 7.1 gives the caller `UNKNOWN_EXTERNAL` at the call, beside
// the reason that refused it. The first method of each pair of kinds below has operands that would link, so its `UNKNOWN_EXTERNAL`
// is the rule at work and not an effect of the operands:
//   syncCopy, floatCopy, handlerCopy  two `int[]` operands, refused by step 1 (MONITOR, FLOAT:F, EXCEPTION_HANDLER);
//   syncMixed     an `int[]` and a `long[]`; syncNested two `int[][]`; syncNulls both operands `null`; syncObject operands merged to `Object`.
// A caller that only a type row of step 3 refuses has the analysis, and the call is read with it (the same item): operands that
// are `[I` and `[I` link, and the caller has no `UNKNOWN_EXTERNAL` (`mergeLinked`: the `val o: Any? = if (c) ia else la` merge is the refusal,
// the copy of `ia` into `dst` links); a merge to `Object`, mixed element types, nested arrays and two `null`s do not link
// (`mergeMixed`, `mergeNulls`, `mergeNested`), so those callers have the type row's `UNSUPPORTED_INSN` and the `UNKNOWN_EXTERNAL`.
// `plainCopy` is the call alone, in a caller nothing refuses.
package ownership

@Synchronized
fun syncCopy(a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, 1)
}

fun floatCopy(f: Float, a: IntArray, b: IntArray) {
    System.arraycopy(a, 0, b, 0, 1)
}

fun handlerCopy(a: IntArray, b: IntArray) {
    try {
        System.arraycopy(a, 0, b, 0, 1)
    } catch (e: RuntimeException) {
        b[0] = 0
    }
}

@Synchronized
fun syncMixed(a: IntArray, b: LongArray) {
    System.arraycopy(a, 0, b, 0, 1)
}

@Synchronized
fun syncNested(a: Array<IntArray>, b: Array<IntArray>) {
    System.arraycopy(a, 0, b, 0, 1)
}

@Synchronized
fun syncNulls() {
    System.arraycopy(null, 0, null, 0, 0)
}

@Synchronized
fun syncObject(c: Boolean, ia: IntArray, la: LongArray, dst: IntArray) {
    val o: Any = if (c) ia else la
    System.arraycopy(o, 0, dst, 0, 1)
}

fun mergeLinked(c: Boolean, ia: IntArray, la: LongArray, dst: IntArray, n: Int) {
    val o: Any? = if (c) ia else la
    System.arraycopy(ia, 0, dst, 0, n)
    if (o == null) {
        dst[0] = 0
    }
}

fun mergeMixed(c: Boolean, ia: IntArray, la: LongArray, n: Int) {
    val o: Any = if (c) ia else la
    System.arraycopy(o, 0, ia, 0, n)
}

fun mergeNulls(c: Boolean, ia: IntArray, la: LongArray) {
    val o: Any? = if (c) ia else la
    System.arraycopy(null, 0, null, 0, 0)
    if (o == null) {
        ia[0] = 0
    }
}

fun mergeNested(c: Boolean, ia: IntArray, la: LongArray, m: Array<IntArray>) {
    val o: Any? = if (c) ia else la
    System.arraycopy(m, 0, m, 0, 0)
    if (o == null) {
        ia[0] = 0
    }
}

fun plainCopy(a: IntArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}
