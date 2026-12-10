; Reviewer probe for M6-G5 (no fixture marker; only assembled, never lifted). `itf` on both instructions in classes of major 52, 58
; and 65 beside a class of major 51 that has none (docs/fixture-format.md 7: the enclosing class's version decides), and the same
; calls without `itf` (tag 10). tools/tags6g.py reads the tags.
.class spec/Maj51 51
.method public static f (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I
  ireturn
.end
.class spec/Maj52 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V itf
  return
.end
.method private p ()I
  iconst_1
  ireturn
.end
.method public q ()I
  aload_0
  invokespecial spec/Maj52 p ()I itf
  aload_0
  invokespecial spec/Maj52 p ()I
  iadd
  ireturn
.end
.method public static f (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I itf
  iload_0
  invokestatic java/lang/Math abs (I)I    ; a comment after the descriptor is no operand
  iadd
  ireturn
.end
.class spec/Maj58 58
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V itf ; and none after itf
  return
.end
.method public static f (I)I
  iload_0
  invokestatic spec/Maj52 f (I)I itf
  ireturn
.end
.class spec/Maj65 65
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public static f (I)I
  iload_0
  invokestatic java/lang/Integer bitCount (I)I itf
  invokestatic spec/Maj51 f (I)I
  ireturn
.end
