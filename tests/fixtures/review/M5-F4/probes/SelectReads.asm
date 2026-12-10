; REVIEW M5-F4 (reviewer; not a fixture: run.sh puts a header on a copy in a scratch root). Finding F1's shapes for the lifter:
; docs/ir-spec.md L34 step 2 and 2.6 refuse an invokeinterface when a class whose selection is computed cannot be written, or a
; superclass or superinterface of one "that the selection reads" cannot be written. JVMS 5.4.6 reads the class and its superclasses up
; to the one that declares an overrider, and the superinterfaces only when none does. `#` makes a name that 2.2 forbids.
; declBadIface: S1Sq declares area and implements S1Shape and S1Bad# (not read): cha.  declOkIface: the same with S2Ok: cha.
; declBadSuperIface: S3Sq declares area and implements S3J, which extends S3K# (not read): cha.
; declBadAbsSuper: S4Sq declares area and extends the abstract S4Abs, which implements S4K# (not read): cha.
; declBadMid: S5Sq declares area and extends S5Mid, whose superclass is S5Bad# (S5Mid cannot be written; not read): the caller has
;   UNKNOWN_EXTERNAL for S5Sq's constructor (it calls S5Mid's, which has no model), and no UNRESOLVED_DISPATCH.
; inheritedDefaultBad: S6Sq declares no area and implements S6Def#, whose default the selection reads: UNRESOLVED_DISPATCH.
; abstractBadImpl: S7Abs# is abstract and implements S7Shape; its selection is not computed: cha to S7Sq.area.
; inheritedFromBadBase: S8Sq extends S8Base#, so S8Sq cannot be written (its superclass's name): new, constructor and dispatch refused.
.class spec/SelectReads 52
.method public static declBadIface (I)I
  new spec/S1Sq
  dup
  iload_0
  invokespecial spec/S1Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S1Shape area ()I
  ireturn
.end
.method public static declOkIface (I)I
  new spec/S2Sq
  dup
  iload_0
  invokespecial spec/S2Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S2Shape area ()I
  ireturn
.end
.method public static declBadSuperIface (I)I
  new spec/S3Sq
  dup
  iload_0
  invokespecial spec/S3Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S3Shape area ()I
  ireturn
.end
.method public static declBadAbsSuper (I)I
  new spec/S4Sq
  dup
  iload_0
  invokespecial spec/S4Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S4Shape area ()I
  ireturn
.end
.method public static declBadMid (I)I
  new spec/S5Sq
  dup
  iload_0
  invokespecial spec/S5Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S5Shape area ()I
  ireturn
.end
.method public static inheritedDefaultBad (I)I
  new spec/S6Sq
  dup
  iload_0
  invokespecial spec/S6Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S6Shape area ()I
  ireturn
.end
.method public static abstractBadImpl (I)I
  new spec/S7Sq
  dup
  iload_0
  invokespecial spec/S7Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S7Shape area ()I
  ireturn
.end
.method public static inheritedFromBadBase (I)I
  new spec/S8Sq
  dup
  iload_0
  invokespecial spec/S8Sq <init> (I)V
  astore_1
  aload_1
  invokeinterface spec/S8Shape area ()I
  ireturn
.end
.method public static taintedAbsSuper (Lspec/S9Sq;)I
  aload_0
  invokeinterface spec/S9Shape area ()I
  ireturn
.end
.method public static dupFieldsAbsSuper (Lspec/S10Sq;)I
  aload_0
  invokeinterface spec/S10Shape area ()I
  ireturn
.end
.method public static virtualBadIface (Lspec/S11Sq;)I
  aload_0
  invokevirtual spec/S11A m ()I
  ireturn
.end
.class interface spec/S1Shape 52
.method public abstract area ()I
.end
.class interface spec/S1Bad# 52
.method public abstract noop ()I
.end
.class final spec/S1Sq 52
.implements spec/S1Shape
.implements spec/S1Bad#
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/S1Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S1Sq s I
  ireturn
.end
.method public noop ()I
  iconst_0
  ireturn
.end
.class interface spec/S2Shape 52
.method public abstract area ()I
.end
.class interface spec/S2Ok 52
.method public abstract noop ()I
.end
.class final spec/S2Sq 52
.implements spec/S2Shape
.implements spec/S2Ok
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/S2Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S2Sq s I
  ireturn
.end
.method public noop ()I
  iconst_0
  ireturn
.end
.class interface spec/S3Shape 52
.method public abstract area ()I
.end
.class interface spec/S3K# 52
.method public abstract noop ()I
.end
.class interface spec/S3J 52
.implements spec/S3K#
.method public abstract noop2 ()I
.end
.class final spec/S3Sq 52
.implements spec/S3Shape
.implements spec/S3J
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/S3Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S3Sq s I
  ireturn
.end
.method public noop ()I
  iconst_0
  ireturn
.end
.method public noop2 ()I
  iconst_0
  ireturn
.end
.class interface spec/S4Shape 52
.method public abstract area ()I
.end
.class interface spec/S4K# 52
.method public abstract noop ()I
.end
.class abstract spec/S4Abs 52
.implements spec/S4K#
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/S4Sq 52
.super spec/S4Abs
.implements spec/S4Shape
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial spec/S4Abs <init> ()V
  aload_0
  iload_1
  putfield spec/S4Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S4Sq s I
  ireturn
.end
.method public noop ()I
  iconst_0
  ireturn
.end
.class interface spec/S5Shape 52
.method public abstract area ()I
.end
.class spec/S5Bad# 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/S5Mid 52
.super spec/S5Bad#
.method public <init> ()V
  aload_0
  invokespecial spec/S5Bad# <init> ()V
  return
.end
.class final spec/S5Sq 52
.super spec/S5Mid
.implements spec/S5Shape
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial spec/S5Mid <init> ()V
  aload_0
  iload_1
  putfield spec/S5Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S5Sq s I
  ireturn
.end
.class interface spec/S6Shape 52
.method public abstract area ()I
.end
.class interface spec/S6Def# 52
.implements spec/S6Shape
.method public area ()I
  iconst_5
  ireturn
.end
.class final spec/S6Sq 52
.implements spec/S6Def#
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class interface spec/S7Shape 52
.method public abstract area ()I
.end
.class final spec/S7Sq 52
.implements spec/S7Shape
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/S7Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S7Sq s I
  ireturn
.end
.class abstract spec/S7Abs# 52
.implements spec/S7Shape
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class interface spec/S8Shape 52
.method public abstract area ()I
.end
.class spec/S8Base# 52
.field public s I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public area ()I
  aload_0
  getfield spec/S8Base# s I
  ireturn
.end
.class final spec/S8Sq 52
.super spec/S8Base#
.implements spec/S8Shape
.method public <init> (I)V
  aload_0
  invokespecial spec/S8Base# <init> ()V
  return
.end
.class interface spec/S9Shape 52
.method public abstract area ()I
.end
.class abstract spec/S9Base 52
.implements spec/S9Shape
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class abstract spec/S9Bad# 52
.super spec/S9Base
.method public <init> ()V
  aload_0
  invokespecial spec/S9Base <init> ()V
  return
.end
.class final spec/S9Sq 52
.super spec/S9Base
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial spec/S9Base <init> ()V
  aload_0
  iload_1
  putfield spec/S9Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S9Sq s I
  ireturn
.end
.class interface spec/S10Shape 52
.method public abstract area ()I
.end
.class abstract spec/S10Abs 52
.field public d I
.field public d J
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/S10Sq 52
.super spec/S10Abs
.implements spec/S10Shape
.field public s I
.method public <init> (I)V
  aload_0
  invokespecial spec/S10Abs <init> ()V
  aload_0
  iload_1
  putfield spec/S10Sq s I
  return
.end
.method public area ()I
  aload_0
  getfield spec/S10Sq s I
  ireturn
.end
.class interface spec/S11K# 52
.method public abstract noop ()I
.end
.class spec/S11A 52
.implements spec/S11K#
.field public s I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public m ()I
  aload_0
  getfield spec/S11A s I
  ireturn
.end
.method public noop ()I
  iconst_0
  ireturn
.end
.class final spec/S11Sq 52
.super spec/S11A
.method public <init> ()V
  aload_0
  invokespecial spec/S11A <init> ()V
  return
.end
