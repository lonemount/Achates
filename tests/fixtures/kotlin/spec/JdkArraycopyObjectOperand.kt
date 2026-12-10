// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyObjectOperand
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V, UNSUPPORTED_INSN:iconst_0
// evidence: none
// method: fromMerge
// method: intoMerge

package spec

// Twin of the Java file: `System.arraycopy` whose source (`fromMerge`) or destination (`intoMerge`) is `if (c) a else b` of an
// `IntArray` and a `LongArray`. The verifier merges the arms to `java/lang/Object` (docs/ir-spec.md 7.2 E2 item 3: such a merge does
// not link), and the entry stack of the block after the join is refused by a type row of step 3, at `iconst_0`.
fun fromMerge(c: Boolean, a: IntArray, b: LongArray, dst: IntArray, n: Int) {
    System.arraycopy(if (c) a else b, 0, dst, 0, n)
}

fun intoMerge(c: Boolean, src: IntArray, a: IntArray, b: LongArray, n: Int) {
    System.arraycopy(src, 0, if (c) a else b, 0, n)
}
