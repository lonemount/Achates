; M4-T6 review, round 5: a guard of the F4 repair, not a finding (tools/Judge6.java assembles this listing as the compiler "assembler";
; not a fixture: no marker). Reorder.asm's pre3 shape in a class file of version 49, which has no stack map frames (fixture-format 7:
; below 50 the assembler computes none): after the first goto the frame-based refusal knows no types, and must count both sites. The
; class verifies under the old verifier (java -Xverify:all) and the object comes out with `w` holding the argument. Round 4's refusal
; and a Weave without any refusal credit the judged constructor [1, 3]. Want checks [] or a refusal.
.class final asm6/Old 49
.field w [I
; The delegating constructor (the header says how it orders the write and the this(...) call).
.method <init> ([IZ)V
  goto Pre
Call:
  aload_0
  aload_1
  iconst_1
  iconst_1
  invokespecial asm6/Old <init> ([III)V
  return
Pre:
  aload_0
  aload_1
  putfield asm6/Old w [I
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
  putfield asm6/Old w [I
Done:
  return
.end
; pre3: the witness, through the delegating constructor (k == 1 in the judged one).
.method static pre3 ()V
  new asm6/Old
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/Old <init> ([IZ)V
  pop
  return
.end
