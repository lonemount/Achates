// achates-fixture
// source: promoted:review-M4-T1c
// feature: ExnCtorLink
// compilers: assembler
// milestone: M4
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none

; Findings 5 and 6 (M4-T1c review, round 1). L33 links a constructor of an object class as L19 does (the class accessible, the
; constructor accessible, declared by the class the instruction names); L35 initializes an exception entry by the descriptor alone.
; noCtor: NoStr declares only `()V`, and the call names `(Ljava/lang/String;)V`: resolution finds RuntimeException's, and
; invokespecial of an <init> declared by another class is NoSuchMethodError (JVMS 6.5 invokespecial). privCtor: the constructor is
; private to PrivCtor and the caller is another class: IllegalAccessError at resolution (JVMS 5.4.4). The lifter writes
; `throw review.NoStr` and `throw review.PrivCtor`. The verdict reads the unlinked constructor as one that has no model
; (UNKNOWN_EXTERNAL of the callee, and a row of the lifter for the entry that no modeled constructor initialized: UNSUPPORTED_INSN).
.class review/ExnCtorLink 52
.method public static noCtor ()V
  new review/NoStr
  dup
  ldc "m"
  invokespecial review/NoStr <init> (Ljava/lang/String;)V
  athrow
.end
.method public static privCtor ()V
  new review/PrivCtor
  dup
  invokespecial review/PrivCtor <init> ()V
  athrow
.end
.class review/NoStr 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class review/PrivCtor 52
.super java/lang/RuntimeException
.method private <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
