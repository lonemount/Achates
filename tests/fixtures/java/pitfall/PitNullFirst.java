// achates-fixture
// source: pitfall
// feature: PitNullFirst
// compilers: javac
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null

//
package pitfall;

// `null == a`: javac writes `aconst_null; aload_0; if_acmpne`, a comparison of two references. From M4 docs/ir-spec.md L37 reads
// the analysis' types of the two operands: when one of them is `null` (here the `aconst_null`), `if_acmpne` is `ifnonnull` of the
// other operand, the condition `nullcmp(notnull, a)`, and the method is lifted. Only a comparison of two references that are
// neither `null` is `IDENTITY` (`a == b` on two arrays, say). So the method is an `ACCEPT`: no reference is
// stored or returned, and `a` is only tested, so the ownership rules have nothing to refuse. (In M3 the row was
// `UNSUPPORTED_INSN:if_acmpne`; decision "M3-T1c-nullcmp" moved it to M4.)
// The file is javac only because the shape is javac's: ECJ writes `null == a` as `aload_0; ifnonnull`, which is the bytecode of
// `PitNullCompare.paramIsNull`, which keeps both compilers. This file exists for the `if_acmpne` over a leading `null`.
//
public final class PitNullFirst {
    static int nullFirst(int[] a) { return null == a ? 1 : 0; }
}
