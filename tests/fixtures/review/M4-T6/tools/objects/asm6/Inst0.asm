; M4-T6b review: a control of the F5 repair's scope, not a finding (tools/Judge6.java assembles this listing as the compiler
; "assembler"; not a fixture: no marker). Instance methods that overwrite local 0: their receiver is argument 0 at entry (Weave's
; open), and their result is the value they return, not local 0, so CONSTRUCTOR_LOCAL0 is for constructors only and these are woven and
; judged. keep stores its argument into the receiver and then into local 0 (checks [1], as obj6.Box#keep); drop only stores it into
; local 0 (checks []). The class verifies (java -Xverify:all).
.class final asm6/Inst0 65
.field w [I
.method <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method keep ([I)V
  aload_0
  aload_1
  putfield asm6/Inst0 w [I
  aload_1
  astore_0
  return
.end
.method drop ([I)V
  aload_1
  astore_0
  return
.end
; k1 and d1: the witnesses
.method static k1 ()V
  new asm6/Inst0
  dup
  invokespecial asm6/Inst0 <init> ()V
  iconst_1
  newarray int
  invokevirtual asm6/Inst0 keep ([I)V
  return
.end
.method static d1 ()V
  new asm6/Inst0
  dup
  invokespecial asm6/Inst0 <init> ()V
  iconst_1
  newarray int
  invokevirtual asm6/Inst0 drop ([I)V
  return
.end
