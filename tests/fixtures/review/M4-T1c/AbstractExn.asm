// achates-fixture
// source: promoted:review-M4-T1c
// feature: AbstractExn
// compilers: assembler
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:new
// evidence: none

; Finding 2 (M4-T1c review, round 1). AbsExn is an abstract analysed throwable class with trivial constructors, so 2.6 calls it a
; modeled exception class and the lifter writes `throw review.AbsExn` for f (its record even says kind "abstract"). The JVM throws
; InstantiationError at the `new` (JVMS 6.5 `new`), which the verifier does not check; section 7's row says a `new` of an abstract
; class is UNSUPPORTED_INSN:new, and L31 lists it under "anything else is refused". A class compiled concrete and recompiled
; abstract gives the same class files.
.class review/AbstractExn 52
.method public static f ()V
  new review/AbsExn
  dup
  invokespecial review/AbsExn <init> ()V
  athrow
.end
.class abstract review/AbsExn 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
