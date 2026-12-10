// achates-fixture
// source: jvm-spec
// feature: UnsupJsrRet
// compilers: assembler
// milestone: M2
// verdict: REJECT
// reason: UNSUPPORTED_INSN:jsr, UNSUPPORTED_INSN:ret
// evidence: none

; A `jsr`/`ret` subroutine, the way javac emitted `finally` before class-file version 51 (JVMS 4.10.2.5 and 6.5: `jsr` pushes
; the return address, the subroutine stores it in a local and leaves by `ret`). Version 51 and later forbid both (JVMS 4.9.1),
; so the class is major 49 (Java 5), which has no stack map frames and is not verified by the type-checking verifier. The
; subroutine adds 1 to local 0 and returns to the instruction after the `jsr`. The lifter's step 1 refuses each instruction
; it does not translate: `jsr` and `ret`. The `astore` of the return address is translated from M3 (docs/ir-spec.md L22) and
; the type rows of section 7 are not asked of a method that step 1 refuses, so it is no reason. The method is rejected whole,
; with no evidence (PLAN 9.4, `UNSUPPORTED_INSN` is an unsupported feature).
.class spec/UnsupJsrRet 49
.method public static f (I)I
  iload_0
  jsr L1
  iload_0
  iadd
  ireturn
L1:
  astore_1
  iinc 0 1
  ret 1
.end
