; M4-T6b review: a shape of F5 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker). As
; Local0.asm, but what replaces the receiver in local 0 is an object of the same class: on the path k == 1 the constructor builds a
; fresh Fresh0(a, 0, 1), which stores `a` into its own `w`, and stores it into local 0. The receiver holds nothing; the fresh object is
; dropped. The class verifies (java -Xverify:all). The Weave of M4-T6 round 5 credits the judged constructor [1, 3] (its "result" is
; the fresh object, which holds the argument). Want checks [] or a refusal.
.class final asm6/Fresh0 65
.field w [I
; Judged for checks (1) and (3): k == 0 stores a into the receiver; k == 1 builds another Fresh0 through the path k == 0 and keeps it
; in local 0.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Other
  aload_0
  aload_1
  putfield asm6/Fresh0 w [I
  return
Other:
  new asm6/Fresh0
  dup
  aload_1
  iconst_0
  iload_3
  invokespecial asm6/Fresh0 <init> ([III)V
  astore_0
  return
.end
; l3: the path k == 1 (the shape)
.method static l3 ()V
  new asm6/Fresh0
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/Fresh0 <init> ([III)V
  pop
  return
.end
