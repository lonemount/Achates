// achates-fixture
// source: jvm-spec
// feature: UnsupIrreducible
// compilers: assembler
// milestone: M2
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none

; A loop with two entries (PLAN 7: an irreducible control-flow graph). The cycle is LA -> LB -> LA. It is entered at LA when
; local 0 is not zero (the `ifeq` falls through) and at LB when it is zero (the `ifeq` jumps), so neither block dominates
; the other and no back edge goes to a dominator. javac and kotlinc never write this: structured source has one entry per
; loop. Class-file version 52 carries frames, which the assembler computes; the method verifies. Local 1 grows in each pass
; by 1 (at LA) and 2 (at LB), and the loop leaves when it reaches 100.
.class spec/UnsupIrreducible 52
.method public static f (II)I
  iload_0
  ifeq LB
LA:
  iinc 1 1
  iload_1
  bipush 100
  if_icmpge LEND
LB:
  iinc 1 2
  iload_1
  bipush 100
  if_icmpge LEND
  goto LA
LEND:
  iload_1
  ireturn
.end
