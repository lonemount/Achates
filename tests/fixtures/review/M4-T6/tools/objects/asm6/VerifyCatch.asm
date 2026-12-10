; M4-T6b review, F6 through a woven class that fails verification (tools/Judge6.java assembles this listing as the compiler "assembler";
; not a fixture: no marker). VerifyCatchZ is an owned class, so MonitorRun defines it before the witness runs, but defining does not
; link: the JVM verifies the woven class when the witness first uses it. Its constructor verifies as written: k == 0 calls super(...)
; on local 0, k != 0 copies the receiver to local 3 and calls super(...) on that. Weave marks the activation's start at the first call
; and its catch-all covers the second path's uninitialised code, so the woven class fails verification ("Stack map does not match the
; one at exception handler"), inside the judged method m, whose handler catches the VerifyError and stores a into mat[0], a path the
; program never takes (unwoven, VerifyCatchZ(1) returns normally). Want checks [] or a refusal of the run. Round 5's Weave and M4-T6b's
; credit m [1]; so does a repair that only defines every class before the witness (in build/ only).
.class final asm6/VerifyCatch 65
; judged for check (1): mat[0] = a only when building a VerifyCatchZ throws
.method static m ([[I[I)V
Try:
  new asm6/VerifyCatchZ
  dup
  iconst_1
  invokespecial asm6/VerifyCatchZ <init> (I)V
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
.method static run ()V
  iconst_1
  anewarray [I
  iconst_1
  newarray int
  invokestatic asm6/VerifyCatch m ([[I[I)V
  return
.end
; Not judged: an owned class (a field of type int[]) whose constructor initialises its receiver through local 0 or through local 3.
.class final asm6/VerifyCatchZ 65
.field w [I
.method <init> (I)V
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
