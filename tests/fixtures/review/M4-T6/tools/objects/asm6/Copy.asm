; M4-T6 review, round 5: a guard of the F4 repair, not a finding (tools/Judge6.java assembles this listing as the compiler "assembler";
; not a fixture: no marker). The delegating constructor copies its receiver to local 3, clears local 0, and reaches both sites through
; `aload_3; swap`, with the write after the this(...) call in the code array (reached by a goto, as in Reorder.asm). The refusal must
; follow the receiver's type, not local 0 or the instruction order. The class verifies (java -Xverify:all) and the object comes out
; with `w` holding the argument. Round 4's refusal and a Weave without any refusal credit the judged constructor [1, 3]. Want checks []
; or a refusal.
.class final asm6/Copy 65
.field w [I
; The delegating constructor (the header says how it orders the write and the this(...) call).
.method <init> ([IZ)V
  aload_0
  astore_3
  aconst_null
  astore_0
  goto Pre
Call:
  aload_1
  aload_3
  swap
  iconst_1
  iconst_1
  invokespecial asm6/Copy <init> ([III)V
  return
Pre:
  aload_1
  aload_3
  swap
  putfield asm6/Copy w [I
  goto Call
.end
; Judged for checks (1) and (3), as PreWrite(int[], int, int): k == 0 stores a into the receiver; k == 1 stores nothing.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Done
  aload_0
  aload_1
  putfield asm6/Copy w [I
Done:
  return
.end
; pre3: the witness, through the delegating constructor (k == 1 in the judged one).
.method static pre3 ()V
  new asm6/Copy
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/Copy <init> ([IZ)V
  pop
  return
.end
