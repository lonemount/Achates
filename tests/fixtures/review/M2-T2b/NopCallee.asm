// achates-fixture
// source: promoted:review-M2-T2b
// feature: NopCallee
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: nopCallee(I)I
// method: callsNopCallee(I)I
// method: deadNopCallee(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:nop
// evidence: none
// method: callsDeadNopCallee(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: voidCallee(I)V
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: nopHeadedShape(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none

; Reviewer fixture (M2-T2b): nop through the closure (docs/ir-spec.md 7.1, L19, L21), judged by Lifter.liftDocument with the
; closure on. nopCallee holds three nops and is in M*; callsNopCallee is modeled with the call. deadNopCallee is refused for a
; dead nop (version 49 keeps it: UNSUPPORTED_INSN:nop at 2), so callsDeadNopCallee is UNKNOWN_EXTERNAL. voidCallee returns V:
; refused in M2 (UNSUPPORTED_TYPE:V, UNSUPPORTED_INSN:return), lifted since M3-T1c (L8: a `return` with no value; its nops give
; nothing), accepted by the checker and modeled since M3-T4b (`.ok ()`; the part is ACCEPT, diff+monitor: docs/reviews/M3-T4b.md derived
; it again from the text), and until M4 still no model for a call (V-CALL-1); nopHeadedShape calls it, and its block form is asked about (L19, the
; shape): a cycle entered at two blocks whose lowest-numbered one starts with a nop gives IRREDUCIBLE_CFG at the nop (9). From M4 (M4-T2a
; step 3) L19 takes a V callee: voidCallee is in M* and the call is linked, so nopHeadedShape is IRREDUCIBLE_CFG alone.
.class review/NopCallee 49
.method public static nopCallee (I)I
  nop
  iload_0
  nop
  iconst_3
  iadd
  nop
  ireturn
.end
.method public static callsNopCallee (I)I
  iload_0
  invokestatic review/NopCallee nopCallee (I)I
  nop
  iload_0
  iadd
  ireturn
.end
.method public static deadNopCallee (I)I
  iload_0
  ireturn
  nop
  ireturn
.end
.method public static callsDeadNopCallee (I)I
  nop
  iload_0
  invokestatic review/NopCallee deadNopCallee (I)I
  ireturn
.end
.method public static voidCallee (I)V
  return
.end
.method public static nopHeadedShape (I)I
  iload_0
  invokestatic review/NopCallee voidCallee (I)V
  nop
  iload_0
  ifeq B
A:
  nop
  iinc 0 -1
  iload_0
  ifle E
B:
  nop
  iinc 0 -2
  iload_0
  ifgt A
E:
  iload_0
  ireturn
.end
