; Round 1 of M6-T1b's review (O2), a helper program (no fixture marker): a containing class hold/Holder whose field has the type of
; hold/module-info, read in two ways. useDirect reads the field itself (a getfield whose value has the type of hold/module-info, then
; its int field): it names both classes. useCall reads the int through Holder.get, a callee: it names hold/Holder only, so its type
; reason is the containing class's alone (docs/ownership.md 3: "A method that names it directly, or through such a containing type").
.class final hold/M 52
.method public static useDirect (Lhold/Holder;)I
  aload_0
  getfield hold/Holder c Lhold/module-info;
  getfield hold/module-info v I
  ireturn
.end
.method public static useCall (Lhold/Holder;)I
  aload_0
  invokevirtual hold/Holder get ()I
  ireturn
.end
.class final hold/Holder 52
.field public c Lhold/module-info;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public get ()I
  aload_0
  getfield hold/Holder c Lhold/module-info;
  getfield hold/module-info v I
  ireturn
.end
.class final hold/module-info 52
.field public final v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iconst_1
  putfield hold/module-info v I
  return
.end
