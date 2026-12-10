; M4-T6 review, round 5: a guard of the F4 repair, not a finding (tools/Judge6.java assembles this listing as the compiler "assembler";
; not a fixture: no marker). The delegating constructor stores into its receiver in an exception handler that sits after the this(...)
; call in the code array: the division throws, the handler writes this.w = r and jumps back to the call. The class verifies
; (java -Xverify:all) and the object comes out with `w` holding the argument. Round 4's refusal (code-array order) and a Weave without
; any refusal both weave it and credit the judged constructor [1, 3]; the round-5 refusal reads the handler's stack map frame
; (receiver UNINITIALIZED_THIS) and refuses the class. Want checks [] or a refusal.
.class final asm6/Catch 65
.field w [I
; The delegating constructor (the header says how it orders the write and the this(...) call).
.method <init> ([IZ)V
  goto Try
Call:
  aload_0
  aload_1
  iconst_1
  iconst_1
  invokespecial asm6/Catch <init> ([III)V
  return
Try:
  iconst_1
  iconst_0
  idiv
  pop
End:
  aconst_null
  athrow
Handler:
  pop
  aload_0
  aload_1
  putfield asm6/Catch w [I
  goto Call
  .catch any Try End Handler
.end
; Judged for checks (1) and (3), as PreWrite(int[], int, int): k == 0 stores a into the receiver; k == 1 stores nothing.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Done
  aload_0
  aload_1
  putfield asm6/Catch w [I
Done:
  return
.end
; pre3: the witness, through the delegating constructor (k == 1 in the judged one).
.method static pre3 ()V
  new asm6/Catch
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/Catch <init> ([IZ)V
  pop
  return
.end
