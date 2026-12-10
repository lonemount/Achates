; Reviewer probe for M6-T2c, round 1 (docs/reviews/M6-T2c.md). No fixture marker: run.sh assembles it with the product's assembler
; (tools/Probe2c.java asm) and lifts every method with `achates extract --compiler assembler --closure`. E2 for the J rows: only
; invokestatic of a Methodref whose owner, name and descriptor are a row's links (ok, zdiv, cwide, bcmp, divideIntoLong, old at version
; 49); an InterfaceMethodref (itf), invokevirtual and invokeinterface (virt, virtNull, ifaceNull: ICCE on the JVM), a wrong descriptor
; (wrongRet), the signed helpers of the comparison closures (compareSigned, compareSignedL) and other unsigned JDK methods
; (toUnsignedString, parseU) stay UNKNOWN_EXTERNAL at the instruction.
.class review2c/E2c 52
.method public static virt (Ljava/lang/Integer;II)I
  aload 0
  iload 1
  iload 2
  invokevirtual java/lang/Integer divideUnsigned (II)I
  ireturn
.end
.method public static itf (II)I
  iload 0
  iload 1
  invokestatic java/lang/Integer divideUnsigned (II)I itf
  ireturn
.end
.method public static ok (II)I
  iload 0
  iload 1
  invokestatic java/lang/Integer divideUnsigned (II)I
  ireturn
.end
.method public static wrongRet (JJ)I
  lload 0
  lload 2
  invokestatic java/lang/Long compareUnsigned (JJ)J
  l2i
  ireturn
.end
.method public static compareSigned (II)I
  iload 0
  iload 1
  invokestatic java/lang/Integer compare (II)I
  ireturn
.end
.method public static compareSignedL (JJ)I
  lload 0
  lload 2
  invokestatic java/lang/Long compare (JJ)I
  ireturn
.end
.method public static toUnsignedString (I)I
  iload 0
  invokestatic java/lang/Integer toUnsignedString (I)Ljava/lang/String;
  pop
  iconst_0
  ireturn
.end
.method public static parseU (I)J
  iload 0
  i2l
  invokestatic java/lang/Long toUnsignedString (J)Ljava/lang/String;
  invokestatic java/lang/Long parseUnsignedLong (Ljava/lang/String;)J
  lreturn
.end
.method public static divideIntoLong (II)J
  iload 0
  invokestatic java/lang/Integer toUnsignedLong (I)J
  iload 1
  invokestatic java/lang/Integer toUnsignedLong (I)J
  ldiv
  lreturn
.end
.method public static virtNull (II)I
  aconst_null
  iload 0
  iload 1
  invokevirtual java/lang/Integer divideUnsigned (II)I
  ireturn
.end
.method public static ifaceNull (II)I
  aconst_null
  iload 0
  iload 1
  invokeinterface java/lang/Integer divideUnsigned (II)I
  ireturn
.end
.method public static zdiv (ZZ)I
  iload 0
  iload 1
  invokestatic java/lang/Integer divideUnsigned (II)I
  ireturn
.end
.method public static cwide (C)J
  iload 0
  invokestatic java/lang/Integer toUnsignedLong (I)J
  lreturn
.end
.method public static bcmp (BS)I
  iload 0
  iload 1
  invokestatic java/lang/Integer compareUnsigned (II)I
  ireturn
.end
.class review2c/E2old 49
.method public static old (II)I
  iload 0
  iload 1
  invokestatic java/lang/Integer remainderUnsigned (II)I
  ireturn
.end
