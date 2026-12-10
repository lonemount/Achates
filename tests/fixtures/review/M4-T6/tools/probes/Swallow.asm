// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: Swallow
// compilers: assembler
// milestone: M4
// verdict: REJECT
// covers: rule:fresh-allocations
// method: m([[I[I)V
// reason: ALIAS_STORE
// evidence: monitor
// witness: Swallow#run

; F6 (M4-T6b review): Weave refuses a constructor by throwing while its class is defined, and MonitorRun defines only the witness's
; class and the owned and value classes before the witness runs (none of the latter on a branch whose documents carry no class
; records), so SwallowZ is defined when m first uses it: the refusal is thrown inside m, its handler catches it, and the run goes on
; along a path that the program never takes. m(mat, a) builds a SwallowZ(a) and, on any Throwable from that, stores a into mat[0].
; Unwoven, SwallowZ's constructor returns normally (it only leaves its argument in local 0, F5's shape) and m stores nothing, so the
; witness does not show ALIAS_STORE: want `monitor fail` (round 5's Weave: no violation; a refusal of the run fails too). M4-T6b's
; CONSTRUCTOR_LOCAL0 refuses SwallowZ inside m, and the evidence passes with checks [1].
.class final probe/Swallow 65
.method public static m ([[I[I)V
Try:
  new probe/SwallowZ
  dup
  aload_1
  invokespecial probe/SwallowZ <init> ([I)V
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
  invokestatic probe/Swallow m ([[I[I)V
  return
.end
.class final probe/SwallowZ 65
.field private o Ljava/lang/Object;
.method public <init> ([I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_1
  astore_0
  return
.end
