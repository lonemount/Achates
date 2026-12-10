; M4-T6b review, F6 (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no marker). Weave refuses a
; constructor by throwing while its class is defined, and MonitorRun loads only the owned and value classes before the witness runs:
; an open class of the fixture (here Swallow0Z, open by its field of type Object) is defined when the witness first uses it, so the
; refusal is thrown inside the witness, where the fixture's own handler can catch it, and the run goes on along a path that the
; program never takes. The judged method m(mat, a) builds a Swallow0Z(a) and, on any Throwable from it, stores a into mat[0]. Unwoven,
; Swallow0Z's constructor returns normally (it only leaves its argument in local 0) and m stores nothing: want checks [] (round 5's
; Weave gives []), or a refusal of the run. M4-T6b's CONSTRUCTOR_LOCAL0 refuses Swallow0Z, m catches it, and is credited [1].
.class final asm6/Swallow0 65
; judged for check (1): mat[0] = a only when building a Swallow0Z throws
.method static m ([[I[I)V
Try:
  new asm6/Swallow0Z
  dup
  aload_1
  invokespecial asm6/Swallow0Z <init> ([I)V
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
  invokestatic asm6/Swallow0 m ([[I[I)V
  return
.end
; Not judged: an open class whose constructor overwrites local 0 after super(...) (F5's shape), and stores nothing.
.class final asm6/Swallow0Z 65
.field o Ljava/lang/Object;
.method <init> ([I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_1
  astore_0
  return
.end
