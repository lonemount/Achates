; Reviewer probe for M6-T2f, round 1 (docs/reviews/M6-T2f.md). No fixture marker. One call of each of the seven K roots (KU1's table)
; in a method of its own; run.sh lifts it through the CLI's class-path index (PathIndex, not an in-memory class path) beside the pinned
; jar, a byte-for-byte copy of it under another name, no jar, the jar's own owner class files in a jar of another name, and
; Shadow2f.asm's shadows (KU2: "its symbolic owner is a platform class read from the byte-pinned jar"; 7.1: "Where a class was read
; from decides whether it is a platform class (2.6), never its name"; soundness 5: "the library's jar, or a copy of it byte for byte").
.class review2f/R 52
.method public static uint (I)I
  iload_0
  invokestatic kotlin/UInt constructor-impl (I)I
  ireturn
.end
.method public static ulong (J)J
  lload_0
  invokestatic kotlin/ULong constructor-impl (J)J
  lreturn
.end
.method public static ubyte (I)I
  iload_0
  i2b
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static ushort (I)I
  iload_0
  i2s
  invokestatic kotlin/UShort constructor-impl (S)S
  ireturn
.end
.method public static signed (II)I
  iload_0
  iload_1
  invokestatic kotlin/jvm/internal/Intrinsics compare (II)I
  ireturn
.end
.method public static ucmp (II)I
  iload_0
  iload_1
  invokestatic kotlin/UnsignedKt uintCompare (II)I
  ireturn
.end
.method public static ulcmp (JJ)I
  lload_0
  lload_2
  invokestatic kotlin/UnsignedKt ulongCompare (JJ)I
  ireturn
.end
