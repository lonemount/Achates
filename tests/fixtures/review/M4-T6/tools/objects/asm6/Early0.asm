; M4-T6b review: a shape of F5 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker). As
; Local0.asm, but local 0 is overwritten before super(...), while it holds the uninitialised receiver: on the path k == 1 the
; constructor copies its receiver to local 3, stores the argument `a` into local 0, and initialises the receiver through local 3. The
; receiver holds nothing. The path comes first in the code array, so AdviceAdapter, which does not see `aload_3` as the receiver, places
; no catch-all over the uninitialised code and the woven class verifies. The class verifies (java -Xverify:all). The Weave of M4-T6
; round 5 credits the judged constructor [1, 3] (its "result" is the argument). Want checks [] or a refusal.
.class final asm6/Early0 65
.field w [I
; Judged for checks (1) and (3): k == 1 stores nothing into the receiver and leaves a in local 0; k == 0 stores a into the receiver.
.method <init> ([III)V
  iload_2
  ifeq Plain
  aload_0
  astore_3
  aload_1
  astore_0
  aload_3
  invokespecial java/lang/Object <init> ()V
  return
Plain:
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  aload_1
  putfield asm6/Early0 w [I
  return
.end
; l3: the path k == 1 (the shape)
.method static l3 ()V
  new asm6/Early0
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/Early0 <init> ([III)V
  pop
  return
.end
