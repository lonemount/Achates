; M4-T6b review: a shape of F5 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker). As
; Local0.asm, but local 0 is overwritten only in an exception handler: on the path k == 1 the division throws, the handler stores the
; argument `a` into local 0 and returns normally, and the receiver holds nothing. The class verifies (java -Xverify:all). The Weave of
; M4-T6 round 5 credits the judged constructor [1, 3] (its "result" is the argument). Want checks [] or a refusal. The path k == 0,
; the rejected store, is the control.
.class final asm6/Handler0 65
.field w [I
; Judged for checks (1) and (3): k == 0 stores a into the receiver; k == 1 throws in 1 / (1 - k) and stores a into local 0 instead.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
Try:
  iconst_1
  iconst_1
  iload_2
  isub
  idiv
  pop
End:
  aload_0
  aload_1
  putfield asm6/Handler0 w [I
  return
Handler:
  pop
  aload_1
  astore_0
  return
  .catch java/lang/ArithmeticException Try End Handler
.end
; l3: the path k == 1 (the shape); guilty3: the path k == 0 (the control)
.method static l3 ()V
  new asm6/Handler0
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/Handler0 <init> ([III)V
  pop
  return
.end
.method static guilty3 ()V
  new asm6/Handler0
  dup
  iconst_1
  newarray int
  iconst_0
  iconst_1
  invokespecial asm6/Handler0 <init> ([III)V
  pop
  return
.end
