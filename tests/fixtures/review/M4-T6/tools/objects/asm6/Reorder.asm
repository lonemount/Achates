; M4-T6 review, round 4, finding F4 again (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker).
; PreWrite.asm's delegating constructors with their code reordered: each runs `this.w = r` and then `this(r, 1)` (or `this(r, 1, 1)`), as
; there, but the field write sits after the this(...) call in the code array and is reached by a goto. The class file verifies
; (java -Xverify:all) and runs: the object comes out with `w` holding the argument, which the judged constructors do not store on the
; path the witness takes. Round 4's repair (Weave.visitFieldInsn/visitMethodInsn) looks at the instructions in code-array order, so it
; sees the this(...) call before the write and lets the class through; the judged constructors are credited [1, 3, 5] and [1, 3] as
; in round 3. JVMS 4.10.1.9 lets putfield take uninitializedThis for a field the class declares on any path before the <init> call, and
; a StackMapTable frame at each branch target gives the verifier (and a weaver) that path's types.
.class final asm6/Reorder 65
.field w [I
; The delegating constructors: goto Pre; Call: this(r, 1); return; Pre: this.w = r; goto Call.
.method <init> ([I)V
  goto Pre
Call:
  aload_0
  aload_1
  iconst_1
  invokespecial asm6/Reorder <init> ([II)V
  return
Pre:
  aload_0
  aload_1
  putfield asm6/Reorder w [I
  goto Call
.end
.method <init> ([IZ)V
  goto Pre
Call:
  aload_0
  aload_1
  iconst_1
  iconst_1
  invokespecial asm6/Reorder <init> ([III)V
  return
Pre:
  aload_0
  aload_1
  putfield asm6/Reorder w [I
  goto Call
.end
; Judged for check (5), as PreWrite(int[], int): k == 0 passes a twice (the rejected call); k == 1 passes the receiver and a.
.method <init> ([II)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Other
  aload_1
  aload_1
  invokestatic asm6/ReorderHelp add ([I[I)V
  return
Other:
  aload_0
  aload_1
  invokestatic asm6/ReorderHelp touch (Lasm6/Reorder;[I)V
  return
.end
; Judged for checks (1) and (3), as PreWrite(int[], int, int): k == 0 stores a into the receiver; k == 1 stores nothing.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Done
  aload_0
  aload_1
  putfield asm6/Reorder w [I
Done:
  return
.end

.class final asm6/ReorderHelp 65
.method static add ([I[I)V        ; a[0] = b[0] + 1
  aload_0
  iconst_0
  aload_1
  iconst_0
  iaload
  iconst_1
  iadd
  iastore
  return
.end
.method static touch (Lasm6/Reorder;[I)V   ; a[0]++, the receiver only read
  aload_1
  iconst_0
  dup2
  iaload
  iconst_1
  iadd
  iastore
  return
.end

.class final asm6/ReorderDriver 65
; pre5, pre3: through the reordered delegating constructors (the finding)
.method static pre5 ()V
  new asm6/Reorder
  dup
  iconst_1
  newarray int
  invokespecial asm6/Reorder <init> ([I)V
  pop
  return
.end
.method static pre3 ()V
  new asm6/Reorder
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/Reorder <init> ([IZ)V
  pop
  return
.end
