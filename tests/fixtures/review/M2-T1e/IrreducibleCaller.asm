// achates-fixture
// source: promoted:review-M2-T1e
// feature: IrreducibleCaller
// compilers: assembler
// milestone: M2
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: voidCallee(I)I
// milestone: M4
// reason: IRREDUCIBLE_CFG
// method: jdkVoidCallee(I)I
// method: intCallee(I)I
// milestone: M5
// reason: IRREDUCIBLE_CFG
// method: deadAndVoid(I)I
// milestone: M4
// reason: UNSUPPORTED_INSN

; Reviewer fixture (M2-T1e): the reasons of a caller that the lifter does not translate (docs/ir-spec.md L19, "What is
; refused": a callee of return type V has no model, and "steps 1 to 3 still look at it, so a reason of its own is reported
; beside the callee's"; section 7, steps 3 and 4). The cycle A/B has two entries (from the first block to A by falling
; through and to B by the jump), so 13.2 refuses it: IRREDUCIBLE_CFG at A (offset 4), the step-3 reason. voidCallee calls a
; `()V` method of this class, jdkVoidCallee calls System.gc, intCallee calls Math.abs (no model: not on the class path): each
; must list IRREDUCIBLE_CFG and UNKNOWN_EXTERNAL. deadAndVoid: a `()V` call in code after a return that nothing reaches
; (step 2: UNSUPPORTED_INSN:iconst_0 at the lowest such instruction) and UNKNOWN_EXTERNAL at the call. The listing is version
; 49 so that the dead code stays as written (no frames: docs/fixture-format.md section 7); every part is a REJECT. From M4 (M4-T2a
; step 3) L19 takes a `()V` callee: `nothing` is in M*, so voidCallee is IRREDUCIBLE_CFG alone and deadAndVoid the dead iconst_0 alone
; (its call is linked and its callee modeled: 7.1 gives no UNKNOWN_EXTERNAL); the System.gc and Math.abs callers keep both reasons.
; From M5 (M5-T2c, E2 of docs/ir-spec.md 7.2) Math.abs(I)I is an admitted JDK row and the call links: intCallee keeps IRREDUCIBLE_CFG
; alone (the M5-T2c reviewer step); System.gc is no row of E1 and jdkVoidCallee keeps both.
.class review/IrreducibleCaller 49
.method public static nothing ()V
  return
.end
.method public static voidCallee (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/IrreducibleCaller nothing ()V
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static jdkVoidCallee (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic java/lang/System gc ()V
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static intCallee (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iload_0
  invokestatic java/lang/Math abs (I)I
  pop
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static deadAndVoid (I)I
  iload_0
  ireturn
  iconst_0
  invokestatic review/IrreducibleCaller nothing ()V
  ireturn
.end
