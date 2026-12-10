// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: PairVerify
// compilers: assembler
// milestone: M4
// verdict: REJECT
// covers: rule:identity
// method: m([I[I)I
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PairVerify#run

; F6 under shared-vs-copied through a woven class that fails verification (M4-T6b review, round 2): PairVerifyZ is VerifyCatchZ (k == 0
; calls super(...) on local 0, k != 0 on a copy in local 3; it verifies as written, the woven class does not). m(a, b) builds a
; PairVerifyZ(1) and returns 7; on any Throwable from that it returns a == b. Unwoven both runs return 7: want `shared-vs-copied fail`
; (equal results, or a refusal of the runs). If the VerifyError is thrown inside m, the results differ and the evidence passes, as on
; main, whose MonitorRun defines no class before a shared-vs-copied witness.
.class final probe/PairVerify 65
.method public static m ([I[I)I
Try:
  new probe/PairVerifyZ
  dup
  iconst_1
  invokespecial probe/PairVerifyZ <init> (I)V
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
  invokestatic probe/PairVerify m ([I[I)I
  ireturn
.end
.class final probe/PairVerifyZ 65
.field private w [I
.method public <init> (I)V
  iload_1
  ifne P2
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
P2:
  aload_0
  astore_3
  aload_3
  invokespecial java/lang/Object <init> ()V
  return
.end
