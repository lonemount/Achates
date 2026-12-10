// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkRefusedRaw
// compilers: assembler
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: deadAfter([I[II)I
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
// method: deadAfterAbs(II)I
// reason: UNSUPPORTED_INSN

; Reviewer fixture (M5-T2c, round 1, F2; brought to round 4's closed form in the reviewer's step before round 4): step 2 of
; docs/ir-spec.md section 7 refuses a method with code that no path reaches (UNSUPPORTED_INSN at the lowest such instruction, L14).
; Such a method is not analysed (L12, round 4), so deadAfter's reachable System.arraycopy of its two int[] parameters does not link
; (7.2 E2 3, round 4: "whatever its operands"), and 7.1 adds UNKNOWN_EXTERNAL at it beside the dead iconst_0's reason. deadAfterAbs is
; the control: Math.abs needs no analysis type (E2 1 and 2), and its one reason is the dead code's. Version 49, so that the dead code
; stays as written (docs/fixture-format.md section 7).
.class review/JdkRefusedRaw 49
.method public static deadAfter ([I[II)I
  aload_0
  iconst_0
  aload_1
  iconst_0
  iload_2
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iload_2
  ireturn
  iconst_0
  ireturn
.end
.method public static deadAfterAbs (II)I
  iload_0
  invokestatic java/lang/Math abs (I)I
  ireturn
  iconst_0
  ireturn
.end
