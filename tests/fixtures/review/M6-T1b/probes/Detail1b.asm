; Round 1 of M6-T1b's review (O3), a helper program (no fixture marker). The names are written with the text "\u0085", "\u0086",
; "\u00e9": tools/Asm1b.java puts the characters there before it assembles (the assembler takes no escape in a name).
;   spec/D: callees whose ids differ only in a control character (g<U+0085>, g<U+0086>), each lifted and rejected by the checker
;   (ALIAS_ARGS: one array as both arguments of h, which writes the first and reads the second). `two` calls both, without a line
;   (the assembler writes none), so after the replacement their UNKNOWN_EXTERNAL details are one detail and one reason (ir-spec 7,
;   V-RSN-2; ownership 7). `mixed` calls g<U+0085> and gx: two details, two reasons. `order` calls g<U+0085> and g<U+00E9>: the raw
;   bytes put g<U+0085> (C2 85) first, the replaced ones put g<U+00E9> (C3 A9) before g<U+FFFD> (EF BF BD), and ownership 7 orders the
;   replaced bytes. The callees keep their ids in the manifest.
;   spec/C<U+0085>, spec/C<U+0086>: classes of kind class with Object as super, leaf classes but for their names: open by the name, and
;   the descriptor in the reason is written with U+FFFD; `useBoth` names both, whose details are one after the replacement.
.class final spec/D 52
.method public static two ([I)V
  aload_0
  invokestatic spec/D g\u0085 ([I)V
  aload_0
  invokestatic spec/D g\u0086 ([I)V
  return
.end
.method public static mixed ([I)V
  aload_0
  invokestatic spec/D g\u0085 ([I)V
  aload_0
  invokestatic spec/D gx ([I)V
  return
.end
.method public static order ([I)V
  aload_0
  invokestatic spec/D g\u0085 ([I)V
  aload_0
  invokestatic spec/D g\u00e9 ([I)V
  return
.end
.method public static g\u0085 ([I)V
  aload_0
  aload_0
  invokestatic spec/D h ([I[I)V
  return
.end
.method public static g\u0086 ([I)V
  aload_0
  aload_0
  invokestatic spec/D h ([I[I)V
  return
.end
.method public static g\u00e9 ([I)V
  aload_0
  aload_0
  invokestatic spec/D h ([I[I)V
  return
.end
.method public static gx ([I)V
  aload_0
  aload_0
  invokestatic spec/D h ([I[I)V
  return
.end
.method public static h ([I[I)V
  aload_0
  iconst_0
  aload_1
  iconst_1
  iaload
  iastore
  return
.end
.class final spec/U 52
.method public static useNel (Lspec/C\u0085;)I
  aload_0
  getfield spec/C\u0085 v I
  ireturn
.end
.method public static useBoth (Lspec/C\u0085;Lspec/C\u0086;)I
  aload_0
  getfield spec/C\u0085 v I
  aload_1
  getfield spec/C\u0086 v I
  iadd
  ireturn
.end
.class spec/C\u0085 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/C\u0086 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
