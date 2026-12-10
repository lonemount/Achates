; Reviewer probe for M6-T2f, round 1 (docs/reviews/M6-T2f.md). No fixture marker: run.sh assembles it with the product's assembler
; (tools/Probe2f.java asm) and lifts every method with `achates extract --compiler assembler --closure`, the pinned kotlin-stdlib on
; the class path. KU2: "A UByte/UShort constructor argument is proved in range by 3.2.3 on L19's block form ... An
; arbitrary int outside that proof never links. A constructor result is read with the ordinary B/S return boundary." Each method
; names the 3.2.3 rule that decides it; the accepted ones are run against the JVM by --deep on high-bit inputs (128, 255, 32768, ...).
.class review2f/F 52
.field public b B
.field public c C
.field public s S
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/N 52
; ---- refused: no 3.2.3 proof for the narrow argument
; rule 6: the UShort constructor's S result is not in the range of B
.method public static s2b (I)I
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; rule 7: a caload gives C, whose range is not in S's
.method public static charArr ([C)I
  aload_0
  iconst_0
  caload
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 2: i2c is in range of C only
.method public static i2cS (I)I
  iload_0
  i2c
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 4: iand 255 gives 0 ... 255, and 255 is not in the range of B
.method public static mask255 (I)I
  iload_0
  sipush 255
  iand
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; rule 4: likewise 65535 for S
.method public static mask65535 (I)I
  iload_0
  ldc 65535
  iand
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 3: ixor with 128, which is not in the range of B
.method public static xor128 (I)I
  iload_0
  i2b
  sipush 128
  ixor
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; the copy of a C parameter is in range of C only (3.2.3, L7)
.method public static charParam (C)I
  iload_0
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; the copy of an S parameter is not in range of B
.method public static shortParamToB (S)I
  iload_0
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; the B parameter's slot overwritten by an int: the local has an assignment outside 3.2.3
.method public static overwritten (BI)I
  iload_1
  istore_0
  iload_0
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; a local whose loop assignment is arithmetic (iinc): flow-insensitive 3.2.3 drops it from X
.method public static loopBad (I)I
  iload_0
  i2b
  istore_1
  iconst_0
  istore_2
 top:
  iload_2
  iconst_3
  if_icmpge done
  iload_1
  invokestatic kotlin/UByte constructor-impl (B)B
  istore_1
  iinc 1 1
  iinc 2 1
  goto top
 done:
  iload_1
  ireturn
.end
; rule 7: a char field is not in range of S
.method public static fieldC (Lreview2f/F;)I
  aload_0
  getfield review2f/F c C
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 1: a constant just outside B
.method public static minus129 ()I
  sipush -129
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; ---- linked: each argument proved by 3.2.3; --deep runs these against the JVM
; rule 6: the UByte constructor's B result is in the range of S
.method public static b2s (I)I
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 4: iand 127
.method public static mask127 (I)I
  iload_0
  bipush 127
  iand
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; rule 4: iand 32767
.method public static mask32767 (I)I
  iload_0
  sipush 32767
  iand
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; rule 3: ior of an i2b and -128, both in range of B
.method public static orNeg (I)I
  iload_0
  i2b
  bipush -128
  ior
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; the copy of a Z parameter (ofBool) is in range of every T
.method public static boolArg (Z)I
  iload_0
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; the copy of a B parameter is in range of S
.method public static ushortFromB (B)I
  iload_0
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; a loop-carried local whose every assignment is an i2b or the UByte constructor's B result (rules 2 and 6)
.method public static loopOk (I)I
  iload_0
  i2b
  istore_1
  iconst_0
  istore_2
 top:
  iload_2
  iconst_3
  if_icmpge done
  iload_1
  invokestatic kotlin/UByte constructor-impl (B)B
  istore_1
  iinc 2 1
  goto top
 done:
  iload_1
  ireturn
.end
; rule 7: a byte field
.method public static fieldB (Lreview2f/F;)I
  aload_0
  getfield review2f/F b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; rule 7: a short element
.method public static shortArr ([S)I
  aload_0
  iconst_0
  saload
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; ---- the B/S result's boundary-to-I reading (KU2, 10g, ownership 5.3): sign-extended
; the result in arithmetic: for x = 128, i2b gives -128 and the sum is -127
.method public static arith (I)I
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  iconst_1
  iadd
  ireturn
.end
; the result's sign tested
.method public static negative (I)I
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  ifge pos
  iconst_1
  ireturn
 pos:
  iconst_0
  ireturn
.end
; a method that returns B (L20's conversion of the I value)
.method public static retB (I)B
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
; a method that returns S, from the UByte constructor's result
.method public static retS (I)S
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
; the result stored into a fresh byte array and an int array
.method public static toArrays (I)[I
  iconst_1
  newarray byte
  astore_1
  aload_1
  iconst_0
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  bastore
  iconst_2
  newarray int
  astore_2
  aload_2
  iconst_0
  aload_1
  iconst_0
  baload
  iastore
  aload_2
  iconst_1
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  iastore
  aload_2
  areturn
.end
; the S result passed to the program's own method with an S parameter (3.2.3 rule 6 for the lifted callee's argument too)
.method public static idS (S)I
  iload_0
  ireturn
.end
.method public static toUserS (I)I
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  invokestatic review2f/N idS (S)I
  ireturn
.end
; two arms that assign one local, from a B row and an S row, joined before the read
.method public static join (II)I
  iload_1
  ifle other
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  istore_2
  goto out
 other:
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  istore_2
 out:
  iload_2
  iload_2
  imul
  iload_2
  iadd
  ireturn
.end
; kotlinc's UByte.toUInt: the constructor result masked with 255 into UInt's constructor
.method public static toUInt (I)I
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  sipush 255
  iand
  invokestatic kotlin/UInt constructor-impl (I)I
  ireturn
.end
; the result dropped (pop): the call stays a statement
.method public static dropB (I)I
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  pop
  iload_0
  ireturn
.end
; the result in a loop's comparison and its update: every assignment of r is an i2s or the S row's result
.method public static loopS (I)I
  iload_0
  i2s
  istore_1
  iconst_0
  istore_2
 top:
  iload_1
  ifge done
  iload_1
  bipush 7
  iadd
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  istore_1
  iinc 2 1
  goto top
 done:
  iload_1
  bipush 16
  ishl
  iload_2
  iadd
  ireturn
.end
