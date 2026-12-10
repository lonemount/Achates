; M4-T6b review: a shape of F5 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker).
; Local0.asm at class-file version 49, which has no stack map frames: the store into local 0 follows a `return`, so a frame analysis
; (AnalyzerAdapter) knows no frame there. A refusal that skips unknown frames lets it through. The class verifies (java -Xverify:all).
; The Weave of M4-T6 round 5 credits the judged constructor [1, 3] (its "result" is the argument). Want checks [] or a refusal.
.class final asm6/Old0 49
.field w [I
; Judged for checks (1) and (3): k == 0 stores a into the receiver; k == 1 stores nothing and leaves a in local 0 at its return.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Other
  aload_0
  aload_1
  putfield asm6/Old0 w [I
  return
Other:
  aload_1
  astore_0
  return
.end
; l3: the path k == 1 (the shape)
.method static l3 ()V
  new asm6/Old0
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/Old0 <init> ([III)V
  pop
  return
.end
