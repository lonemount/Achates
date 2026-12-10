// achates-fixture
// source: jvm-spec
// feature: NamesUnwritableOverrider
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaClass(I)I
// method: viaOther(I)I
// method: viaIface(I)I
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// method: viaSuperIface(I)I
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none

; Dispatch when a class that the selection reads cannot be written (docs/ir-spec.md L34 step 2, 2.6). The lifter computes the selection
; of every concrete analysed class that implements the interface of an `invokeinterface`; if such a class, or a superclass or a
; superinterface of it, cannot be written, the call has no single target and the method is refused with `UNRESOLVED_DISPATCH`: the
; class is not left out of the selections. A name with `#` cannot be written (2.2 forbids it; JVMS 4.2.2 allows it).
; `viaIface`: `UoShape` is implemented by the final class `UoSq` and by `UoBad#Impl`, which cannot be written, so the selections of
; `UoShape.area` are not all known. REJECT. The same call by `invokevirtual UoSq.area` (`viaClass`) is exact, because `UoSq` is final,
; and the other class is not looked at: ACCEPT, no `closed_world` needed.
; `viaOther`: `UoOther` is implemented by `UoSq2` alone; the class that cannot be written implements a different interface
; (`UoUnrelated`), so it is not among the classes whose selections the call reads. The one selection is `UoSq2.area`: ACCEPT, `cha`.
; `viaSuperIface`: `UoSq3` implements `UoShape3` and also `UoIface#`, an interface that cannot be written; the selection of `UoSq3`
; reads its superinterfaces, so the call through `UoShape3` is refused. REJECT.
.class spec/NamesUnwritableOverrider 52
.method public static viaIface (I)I
  new spec/UoSq
  dup
  iload_0
  invokespecial spec/UoSq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/UoShape area ()I
  ireturn
.end
.method public static viaClass (I)I
  new spec/UoSq
  dup
  iload_0
  invokespecial spec/UoSq <init> (I)V
  astore_1
  aload_1
  invokevirtual spec/UoSq area ()I
  ireturn
.end
.method public static viaOther (I)I
  new spec/UoSq2
  dup
  iload_0
  invokespecial spec/UoSq2 <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/UoOther area ()I
  ireturn
.end
.method public static viaSuperIface (I)I
  new spec/UoSq3
  dup
  iload_0
  invokespecial spec/UoSq3 <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/UoShape3 area ()I
  ireturn
.end
.class interface spec/UoShape 52
.method public abstract area ()I
.end
.class final spec/UoSq 52
.implements spec/UoShape
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/UoSq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/UoSq s I
  ireturn
.end
.class final spec/UoBad#Impl 52
.implements spec/UoShape
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public area ()I
  aload_0
  iconst_0
  ireturn
.end
.class interface spec/UoOther 52
.method public abstract area ()I
.end
.class interface spec/UoUnrelated 52
.method public abstract area ()I
.end
.class final spec/UoSq2 52
.implements spec/UoOther
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/UoSq2 s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/UoSq2 s I
  ireturn
.end
.class final spec/UoBad2#Impl 52
.implements spec/UoUnrelated
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public area ()I
  aload_0
  iconst_0
  ireturn
.end
.class interface spec/UoShape3 52
.method public abstract area ()I
.end
.class interface spec/UoIface# 52
.method public abstract noop ()V
.end
.class final spec/UoSq3 52
.implements spec/UoShape3
.implements spec/UoIface#
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/UoSq3 s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/UoSq3 s I
  ireturn
.end
.method public noop ()V
  return
.end
