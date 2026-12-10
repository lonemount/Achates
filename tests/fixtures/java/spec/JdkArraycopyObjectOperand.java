// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyObjectOperand
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V, UNSUPPORTED_INSN:iconst_0
// evidence: none
// method: fromMerge
// method: intoMerge

package spec;

// `System.arraycopy` where an operand has no unique primitive array type (docs/ir-spec.md 7.2 E2 item 3: "A merge typed as
// `java/lang/Object`, mixed element types, nested arrays and object arrays do not link"). The operand is the conditional
// expression `c ? a : b` of an `int[]` and a `long[]`, written in the argument itself: the verifier merges the two arms to
// `java/lang/Object` at the join, and the other operand is an `int[]`, so a link that took the type of the other operand would link
// the call. No local of type `Object` is written. Each method has two reasons, both from the text: the call is `UNKNOWN_EXTERNAL`,
// and the entry stack of the block after the join holds a reference of no array type the IR can name, so the block is refused
// at its first instruction, `iconst_0` in both methods (docs/ir-spec.md 7, "The type rows (step 3)": "`c ? ia : la` passed on";
// L15, "Entry"). A caller refused by a type row of step 3 has the analysis, and E2 item 3 reads it, so the operand's type here is
// `java/lang/Object` and not "no type". `JdkArraycopyMixed.sameTypeControl` is the accepted call of two `int[]`.
public final class JdkArraycopyObjectOperand {
    static void fromMerge(boolean c, int[] a, long[] b, int[] dst, int n) {
        System.arraycopy(c ? a : b, 0, dst, 0, n);
    }

    static void intoMerge(boolean c, int[] src, int[] a, long[] b, int n) {
        System.arraycopy(src, 0, c ? a : b, 0, n);
    }
}
