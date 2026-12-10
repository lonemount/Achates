; The reviewer's probe of the class-name guard (round 2; no marker: run.sh adds a header in a scratch root). docs/ownership.md
; section 3: "A class whose binary name is not an ASCII name [A-Za-z_$][A-Za-z0-9_$]* in each dot-separated segment is open and
; reports UNSUPPORTED_TYPE:<descriptor> with no line ... applied before the type fixed point". Every class below but the primary one
; is final with one final int field, so each is a value class unless its name is refused (Mid9 and Outer9 hold a field instead).
; - the four letters that a case-insensitive ASCII match takes for ASCII (naming.md rule 3: U+212A, U+017F, U+0130, U+0131), a
;   non-ASCII digit after a letter (U+0663), a digit first, a non-ASCII package segment, a default-package hyphen: refused;
; - `$` alone, `_` first, `Outer$In`: ASCII segments, accepted (useDollar, useUnder, useInner);
; - Outer9 holds Mid9, which holds Hy-phen9: both open, through two levels of the fixed point (useOuter);
; - the refused class as a result (retHy), a local made by new (newHy), a null constant passed for its parameter (callUseHy: an
;   own reason, so no closure reason: section 8, "Callees"), an array of it (arrHy: the lifter's), its instance method (get);
; - its static method twice(I)I names no type of it: section 3 does not judge the class, so twice and its caller callTwice are
;   accepted. --deep runs callTwice's differential (diff+monitor): its model calls spec.«Hy-phen9».twice, and no codec reads the
;   class name.
.class spec/Probes9Names 52
.method public static useKelvin (Lspec/Key;)I
  aload_0
  getfield spec/Key v I
  ireturn
.end
.method public static useLongS (Lspec/ſtate;)I
  aload_0
  getfield spec/ſtate v I
  ireturn
.end
.method public static useDotI (Lspec/İd;)I
  aload_0
  getfield spec/İd v I
  ireturn
.end
.method public static useDotless (Lspec/ıd;)I
  aload_0
  getfield spec/ıd v I
  ireturn
.end
.method public static useArDigit (Lspec/A٣;)I
  aload_0
  getfield spec/A٣ v I
  ireturn
.end
.method public static useDigit (Lspec/9lives;)I
  aload_0
  getfield spec/9lives v I
  ireturn
.end
.method public static useDollar (Lspec/$;)I
  aload_0
  getfield spec/$ v I
  ireturn
.end
.method public static useUnder (Lspec/_x$y;)I
  aload_0
  getfield spec/_x$y v I
  ireturn
.end
.method public static useInner (Lspec/Outer$In;)I
  aload_0
  getfield spec/Outer$In v I
  ireturn
.end
.method public static usePkg (Lspé/Val;)I
  aload_0
  getfield spé/Val v I
  ireturn
.end
.method public static useDefault (LHy-phen9;)I
  aload_0
  getfield Hy-phen9 v I
  ireturn
.end
.method public static useOuter (Lspec/Outer9;)I
  aload_0
  getfield spec/Outer9 n I
  ireturn
.end
.method public static callTwice (I)I
  iload_0
  invokestatic spec/Hy-phen9 twice (I)I
  ireturn
.end
.method public static retHy ()Lspec/Hy-phen9;
  aconst_null
  areturn
.end
.method public static arrHy ([Lspec/Hy-phen9;)I
  aload_0
  arraylength
  ireturn
.end
.method public static useHy (Lspec/Hy-phen9;)I
  aload_0
  getfield spec/Hy-phen9 v I
  ireturn
.end
.method public static callUseHy ()I
  aconst_null
  invokestatic spec/Probes9Names useHy (Lspec/Hy-phen9;)I
  ireturn
.end
.method public static newHy (I)I
  new spec/Hy-phen9
  dup
  iload_0
  invokespecial spec/Hy-phen9 <init> (I)V
  getfield spec/Hy-phen9 v I
  ireturn
.end
.class final spec/Key 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/Key v I
  return
.end
.class final spec/ſtate 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/ſtate v I
  return
.end
.class final spec/İd 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/İd v I
  return
.end
.class final spec/ıd 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/ıd v I
  return
.end
.class final spec/A٣ 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/A٣ v I
  return
.end
.class final spec/9lives 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/9lives v I
  return
.end
.class final spec/$ 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/$ v I
  return
.end
.class final spec/_x$y 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/_x$y v I
  return
.end
.class final spec/Outer$In 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/Outer$In v I
  return
.end
.class final spé/Val 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spé/Val v I
  return
.end
.class final Hy-phen9 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield Hy-phen9 v I
  return
.end
.class final spec/Hy-phen9 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload 1
  putfield spec/Hy-phen9 v I
  return
.end
.method public static twice (I)I
  iload_0
  iconst_2
  imul
  ireturn
.end
.method public get ()I
  aload_0
  getfield spec/Hy-phen9 v I
  ireturn
.end
.class final spec/Mid9 52
.field public final m Lspec/Hy-phen9;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  aconst_null
  putfield spec/Mid9 m Lspec/Hy-phen9;
  return
.end
.class final spec/Outer9 52
.field public final n I
.field public final h Lspec/Mid9;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iconst_0
  putfield spec/Outer9 n I
  aload_0
  aconst_null
  putfield spec/Outer9 h Lspec/Mid9;
  return
.end
