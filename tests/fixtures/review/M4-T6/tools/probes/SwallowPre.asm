// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: SwallowPre
// compilers: assembler
// milestone: M4
// verdict: REJECT
// covers: rule:fresh-allocations
// method: m([[I[I)V
// reason: ALIAS_STORE
// evidence: monitor
// witness: SwallowPre#run

; F6 through round 5's refusal (M4-T6b review): as Swallow.asm, but SwallowPreZ's refused constructor is F4's shape (it stores its
; argument into its receiver and then calls this(a)), so CONSTRUCTOR_PREWRITE is thrown inside m and caught. Unwoven, m stores
; nothing: want `monitor fail`. Round 5's Weave and M4-T6b's both pass the evidence with checks [1].
.class final probe/SwallowPre 65
.method public static m ([[I[I)V
Try:
  new probe/SwallowPreZ
  dup
  aload_1
  iconst_1
  invokespecial probe/SwallowPreZ <init> ([IZ)V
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
  invokestatic probe/SwallowPre m ([[I[I)V
  return
.end
.class final probe/SwallowPreZ 65
.field private o Ljava/lang/Object;
.method public <init> ([IZ)V
  aload_0
  aload_1
  putfield probe/SwallowPreZ o Ljava/lang/Object;
  aload_0
  aload_1
  invokespecial probe/SwallowPreZ <init> ([I)V
  return
.end
.method public <init> ([I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
