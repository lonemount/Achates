; Reviewer probe for M6-T2c, round 1: a class file java/lang/Integer on the class path, whose divideUnsigned returns 42, beside a caller.
; The JVM never defines it (the image's class wins); the lifter links Sh's call to the row, and the class is not analysed. No fixture
; marker; run.sh assembles it into the directory of E2c.asm.
.class java/lang/Integer 52
.method public static divideUnsigned (II)I
  bipush 42
  ireturn
.end
.method public static toUnsignedLong (I)J
  ldc2_w 99
  lreturn
.end
.class review2c/Sh 52
.method public static sh (II)I
  iload 0
  iload 1
  invokestatic java/lang/Integer divideUnsigned (II)I
  ireturn
.end
