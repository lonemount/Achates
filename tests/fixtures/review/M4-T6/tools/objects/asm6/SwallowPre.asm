; M4-T6b review, F6 through round 5's refusal (tools/Judge6.java assembles this listing as the compiler "assembler"; not a fixture: no
; marker). As Swallow0.asm, but the open class's refused constructor is F4's shape: SwallowPreZ(a, b) stores a into its receiver and
; then calls this(a), so CONSTRUCTOR_PREWRITE refuses the class while the witness runs, inside the judged method's handler. Unwoven,
; the constructor returns normally and m stores nothing: want checks [] or a refusal of the run. Round 5's Weave and M4-T6b's credit m
; [1] (the same gap since round 4's refusal).
.class final asm6/SwallowPre 65
; judged for check (1): mat[0] = a only when building a SwallowPreZ throws
.method static m ([[I[I)V
Try:
  new asm6/SwallowPreZ
  dup
  aload_1
  iconst_1
  invokespecial asm6/SwallowPreZ <init> ([IZ)V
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
  invokestatic asm6/SwallowPre m ([[I[I)V
  return
.end
; Not judged: an open class (a field of type Object) whose delegating constructor writes its receiver before this(...).
.class final asm6/SwallowPreZ 65
.field o Ljava/lang/Object;
.method <init> ([IZ)V
  aload_0
  aload_1
  putfield asm6/SwallowPreZ o Ljava/lang/Object;
  aload_0
  aload_1
  invokespecial asm6/SwallowPreZ <init> ([I)V
  return
.end
.method <init> ([I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
