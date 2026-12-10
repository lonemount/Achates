; Reviewer helper program (M3-T1a; no fixture marker: it calls kotlin/jvm/internal/Intrinsics from a hand-assembled class,
; which the product's differential run does not put on a class path). L29's shapes exactly as the text names them, and the
; shapes it does not take: `checkNotNullParameter` of a parameter and of a null entry (a temporary of type `[I`),
; `checkNotNull(Object)` after `dup`, `checkNotNullExpressionValue` with its text, the two-argument `checkNotNull` (an
; ordinary call: the `ldc` is refused and the callee is `UNKNOWN_EXTERNAL`), an `ldc` whose call is in another block, and
; an `ldc` separated from its call by a `nop` (L21: not looked through). Judged by run.sh only.
.class review/Intrinsics 52
.method public static ktParam ([I)I
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  aload 0
  arraylength
  ireturn
.end
.method public static ktNullConst ()I
  aconst_null
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  iconst_1
  ireturn
.end
.method public static ktCheck ([I)I
  aload 0
  dup
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  arraylength
  ireturn
.end
.method public static ktExpr ([I)I
  aload 0
  dup
  ldc "f()"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V
  arraylength
  ireturn
.end
.method public static ktTwoArg ([I)I
  aload 0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V
  iconst_1
  ireturn
.end
.method public static ktSplit ([II)I
  aload 0
  ldc "a"
  iload 1
  ifeq L1
L1:
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  iconst_1
  ireturn
.end
.method public static ktNop ([I)I
  aload 0
  ldc "a"
  nop
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  iconst_1
  ireturn
.end
