; M5-F4's repro (tests/fixtures/CATALOG.md, "Findings of the M5-F4 files (repro)", F1), with the catalog's second name `Module-info`,
; a containing class, and a control whose name the value format spells.
.class spec/HyphenName 52
.method public static useHy (Lspec/module-info;)I
  aload_0
  getfield spec/module-info v I
  ireturn
.end
.method public static useCap (LModule-info;)I
  aload_0
  getfield Module-info v I
  ireturn
.end
.method public static useHolder (Lspec/Holder;)I
  aload_0
  getfield spec/Holder c Lspec/module-info;
  getfield spec/module-info v I
  ireturn
.end
.method public static usePlain (Lspec/Plain;)I
  aload_0
  getfield spec/Plain v I
  ireturn
.end
.class spec/module-info 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class Module-info 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Holder 52
.field public c Lspec/module-info;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Plain 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
