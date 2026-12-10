; M4-T6 review, round 3, finding F4 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker).
; A constructor of a final class may store into a field of its own receiver before its this(...) call: JVMS 4.10.1.9 lets putfield take
; uninitializedThis for a field that the class itself declares, and docs/ownership.md section 4 ("Definite assignment") says so. javac
; and ECJ do not emit it before this(...) (they write this$0 and captured values only before super(...), in the same constructor), but an
; assembler listing may (fixture-format 7: a REJECT with a witness is allowed). The judged constructors <init>([II)V and <init>([III)V
; are then entered, through that this(...), with a receiver that already holds their argument: the sharing is the delegating
; constructor's, made before the activation, and the activation itself does nothing with the argument on the path the witness takes.
.class final asm6/PreWrite 65
.field w [I
; The delegating constructors: this.w = r, then this(r, 1) (or this(r, 1, 1)).
.method <init> ([I)V
  aload_0
  aload_1
  putfield asm6/PreWrite w [I
  aload_0
  aload_1
  iconst_1
  invokespecial asm6/PreWrite <init> ([II)V
  return
.end
.method <init> ([IZ)V
  aload_0
  aload_1
  putfield asm6/PreWrite w [I
  aload_0
  aload_1
  iconst_1
  iconst_1
  invokespecial asm6/PreWrite <init> ([III)V
  return
.end
; Judged for check (5): k == 0 passes a twice (the rejected call); k == 1 passes the receiver and a.
.method <init> ([II)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Other
  aload_1
  aload_1
  invokestatic asm6/PreHelp add ([I[I)V
  return
Other:
  aload_0
  aload_1
  invokestatic asm6/PreHelp touch (Lasm6/PreWrite;[I)V
  return
.end
; Judged for checks (1) and (3): k == 0 stores a into the receiver; k == 1 stores nothing.
.method <init> ([III)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iload_2
  ifne Done
  aload_0
  aload_1
  putfield asm6/PreWrite w [I
Done:
  return
.end

.class final asm6/PreHelp 65
.method static add ([I[I)V        ; a[0] = b[0] + 1: a write that a shared a, b changes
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
.method static touch (Lasm6/PreWrite;[I)V   ; a[0]++, the receiver only read
  aload_1
  iconst_0
  dup2
  iaload
  iconst_1
  iadd
  iastore
  return
.end

.class final asm6/PreWriteDriver 65
; pre5, pre3: through the delegating constructors (the finding); fresh5, fresh3: new on the judged constructor, the same path (nothing);
; guilty5, guilty3: the rejected path (the activation's own sharing)
.method static pre5 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  invokespecial asm6/PreWrite <init> ([I)V
  pop
  return
.end
.method static pre3 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/PreWrite <init> ([IZ)V
  pop
  return
.end
.method static fresh5 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  iconst_1
  invokespecial asm6/PreWrite <init> ([II)V
  pop
  return
.end
.method static guilty5 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  iconst_0
  invokespecial asm6/PreWrite <init> ([II)V
  pop
  return
.end
.method static fresh3 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  iconst_1
  iconst_1
  invokespecial asm6/PreWrite <init> ([III)V
  pop
  return
.end
.method static guilty3 ()V
  new asm6/PreWrite
  dup
  iconst_1
  newarray int
  iconst_0
  iconst_1
  invokespecial asm6/PreWrite <init> ([III)V
  pop
  return
.end
