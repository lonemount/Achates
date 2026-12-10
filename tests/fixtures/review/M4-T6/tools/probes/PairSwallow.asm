// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: PairSwallow
// compilers: assembler
// milestone: M4
// verdict: REJECT
// covers: rule:identity
// method: m([I[I)I
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairSwallow#run

; F6 under shared-vs-copied (M4-T6b review, round 2): m(a, b) builds a PairSwallowZ(a) and returns 7; on any Throwable from that it
; returns a == b. Unwoven, PairSwallowZ's constructor returns normally (it leaves its argument in local 0, F5's shape), so both runs
; return 7 and the results are equal: want `shared-vs-copied fail` (equal results, or a refusal of the runs). If CONSTRUCTOR_LOCAL0
; is thrown inside m, its handler returns 1 with true and 0 with false and the evidence passes. Round 1 of M4-T6b's review: pass.
.class final probe/PairSwallow 65
.method public static m ([I[I)I
Try:
  new probe/PairSwallowZ
  dup
  aload_0
  invokespecial probe/PairSwallowZ <init> ([I)V
  pop
End:
  bipush 7
  ireturn
Handler:
  pop
  aload_0
  aload_1
  if_acmpne Two
  iconst_1
  ireturn
Two:
  iconst_0
  ireturn
  .catch any Try End Handler
.end
.method public static run (Z)I
  iconst_1
  newarray int
  astore_1
  aload_1
  iload_0
  ifeq Copy
  aload_1
  goto Call
Copy:
  iconst_1
  newarray int
Call:
  invokestatic probe/PairSwallow m ([I[I)I
  ireturn
.end
.class final probe/PairSwallowZ 65
.field private o Ljava/lang/Object;
.method public <init> ([I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_1
  astore_0
  return
.end
