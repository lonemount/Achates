; M4-T6 review, round 5: an OPEN finding outside the round's scope (the person scoped round 5 to the F4 repair and to ordering tricks
; against it; tools/objects.txt pins it as `open:`, reported and not failed). tools/Judge6.java assembles this listing as the compiler
; "assembler"; not a fixture: no marker. Weave closes a constructor's activation with `aload 0` as its result (the new object, fixture-
; format 6.2), but a constructor may store another reference into local 0 after its super(...) call: on the path k == 1 the judged
; constructor stores nothing and leaves its argument `a` in local 0, and the activation is credited checks [1, 3] (the "result" is the
; argument). The class verifies (java -Xverify:all). Want checks []. The path k == 0, the rejected store, is the control ([1, 3]).
.class final asm6/Local0 65
.field w [I
; Judged for checks (1) and (3), as PreWrite(int[], int, int): k == 0 stores a into the receiver; k == 1 stores nothing and leaves a in
; local 0 at its return.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Other
  aload_0
  aload_1
  putfield asm6/Local0 w [I
  return
Other:
  aload_1
  astore_0
  return
.end
; l3: the path k == 1 (the finding); guilty3: the path k == 0 (the control)
.method static l3 ()V
  new asm6/Local0
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/Local0 <init> ([III)V
  pop
  return
.end
.method static guilty3 ()V
  new asm6/Local0
  dup
  iconst_1
  newarray int
  iconst_0
  iconst_1
  invokespecial asm6/Local0 <init> ([III)V
  pop
  return
.end
