; The reviewer's assembler probes of M6-F5 (no marker; see Probes9.java).
; irrCopy: a caller that the structurer alone refuses (an irreducible loop after the copy) has step 3's analysis (7.2, E2 item 3,
; second paragraph), so its int[] copy links: IRREDUCIBLE_CFG alone. viaGone: an absent callee whose name holds U+0085, the
; lifter's detail with U+FFFD. viaRej: a lifted callee that the checker rejects (ALIAS_RETURN), the checker's detail with U+FFFD.
.class spec/Probes9Asm 52
.method public static irrCopy ([I[II)V
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iload_2
  ifeq LB
LA:
  iinc 2 1
  iload_2
  bipush 100
  if_icmpge LEND
LB:
  iinc 2 2
  iload_2
  bipush 100
  if_icmpge LEND
  goto LA
LEND:
  return
.end
.method public static viaGone (I)I
  iload_0
  invokestatic spec/Gone9 h (I)I
  ireturn
.end
.method public static viaRej ([I)[I
  aload_0
  invokestatic spec/Probes9Asm g ([I)[I
  areturn
.end
.method public static g ([I)[I
  aload_0
  areturn
.end
