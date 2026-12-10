; M4-T6 review, round 5: a guard of the F4 repair, not a finding (tools/Judge6.java assembles this listing as the compiler "assembler";
; not a fixture: no marker). The delegating constructor loops on a tableswitch that takes the write first and then its default back to
; the this(...) call, which sits before both in the code array and passes a long ahead of the array (the receiver is five stack slots
; down). The class verifies (java -Xverify:all) and the object comes out with `w` holding the argument. Round 4's refusal and a Weave
; without any refusal credit the judged constructor [1, 3]. Want checks [] or a refusal.
.class final asm6/Switch 65
.field w [I
; The delegating constructor (the header says how it orders the write and the this(...) call).
.method <init> ([IZ)V
  iconst_0
  istore_2
  goto Loop
Call:
  aload_0
  lconst_1
  aload_1
  iconst_1
  invokespecial asm6/Switch <init> (J[II)V
  return
Loop:
  iload_2
  tableswitch 0: Pre default: Call
Pre:
  aload_0
  aload_1
  putfield asm6/Switch w [I
  iinc 2 1
  goto Loop
.end
; Judged for checks (1) and (3), as PreWrite(int[], int, int): k == 0 stores a into the receiver; k == 1 stores nothing.
.method <init> (J[II)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload 4
  ifne Done
  aload_0
  aload_3
  putfield asm6/Switch w [I
Done:
  return
.end
; pre3: the witness, through the delegating constructor (k == 1 in the judged one).
.method static pre3 ()V
  new asm6/Switch
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/Switch <init> ([IZ)V
  pop
  return
.end
