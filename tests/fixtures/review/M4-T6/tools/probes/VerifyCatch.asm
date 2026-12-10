// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: VerifyCatch
// compilers: assembler
// milestone: M4
// verdict: REJECT
// covers: rule:fresh-allocations
// method: m([[I[I)V
// reason: ALIAS_STORE
// evidence: monitor
// witness: VerifyCatch#run

; F6 through a woven class that fails verification (M4-T6b review): VerifyCatchZ's constructor verifies as written (k == 0 calls
; super(...) on local 0, k != 0 on a copy in local 3), but Weave's catch-all covers the second path's uninitialised code, so the woven
; class fails verification when m first uses it; m's handler catches the VerifyError and stores a into mat[0], which the unwoven program
; never does. Want `monitor fail` (no violation, or a refusal of the run). Round 5's Weave and M4-T6b's pass the evidence, checks [1].
.class final probe/VerifyCatch 65
.method public static m ([[I[I)V
Try:
  new probe/VerifyCatchZ
  dup
  iconst_1
  invokespecial probe/VerifyCatchZ <init> (I)V
  pop
End:
  return
Handler:
  pop
  aload_0
  iconst_0
  aload_1
  aastore
  return
  .catch any Try End Handler
.end
.method public static run ()V
  iconst_1
  anewarray [I
  iconst_1
  newarray int
  invokestatic probe/VerifyCatch m ([[I[I)V
  return
.end
.class final probe/VerifyCatchZ 65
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
