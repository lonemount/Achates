; Round 1 of M6-T1b's review (O3), a helper program (no fixture marker): class names at the edges of the value format's grammar
; `[A-Za-z_$][A-Za-z0-9_$]*` per dot-separated segment (docs/value-format.md 7; docs/ownership.md 3), each a class of kind class with
; Object as super and one int field, read by a static method of spec/N. Outside the grammar: a segment that starts with a digit
; (spec/8C), a hyphen in the package (my-pkg/C), a non-ASCII letter (spec/C\u00e9, written by tools/Asm1b.java), and a class whose
; name is outside it that another analysed class extends (spec/Leaf-y, extended by spec/Sub). Inside it: a segment that is `$`
; alone, `_` alone, and a nested-class name with a digit after `$` (spec/C$1).
.class final spec/N 52
.method public static use8C (Lspec/8C;)I
  aload_0
  getfield spec/8C v I
  ireturn
.end
.method public static usePkg (Lmy-pkg/C;)I
  aload_0
  getfield my-pkg/C v I
  ireturn
.end
.method public static useAcute (Lspec/C\u00e9;)I
  aload_0
  getfield spec/C\u00e9 v I
  ireturn
.end
.method public static useLeafy (Lspec/Leaf-y;)I
  aload_0
  getfield spec/Leaf-y v I
  ireturn
.end
.method public static useDollar (Lspec/$;)I
  aload_0
  getfield spec/$ v I
  ireturn
.end
.method public static useUnder (Lspec/_;)I
  aload_0
  getfield spec/_ v I
  ireturn
.end
.method public static useNested (Lspec/C$1;)I
  aload_0
  getfield spec/C$1 v I
  ireturn
.end
.class spec/8C 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class my-pkg/C 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/C\u00e9 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Leaf-y 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Sub 52
.super spec/Leaf-y
.method public <init> ()V
  aload_0
  invokespecial spec/Leaf-y <init> ()V
  return
.end
.class spec/$ 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/_ 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/C$1 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
