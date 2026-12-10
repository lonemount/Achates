// achates-fixture
// source: jvm-spec
// feature: NamesUnwritableSubclass
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: readLeaf(Lspec/UwLeaf;)I
// method: UwLeaf#<init>(I)V
// method: passBase(Lspec/UwBase;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwBase;
// evidence: none
// method: passTop(Lspec/UwTop;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwTop;
// evidence: none
// method: passMid(Lspec/UwMid;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwMid;
// evidence: none
// method: passBadFieldName(Lspec/UwBadFieldName;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwBadFieldName;
// evidence: none
// method: passBadFieldType(Lspec/UwBadFieldType;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwBadFieldType;
// evidence: none
// method: passBadSuper(Lspec/UwBadSuper;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwBadSuper;
// evidence: none
// method: readBase(Lspec/UwBase;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/UwBase;, UNSUPPORTED_INSN:getfield
// evidence: none

; A class that cannot be written (docs/ir-spec.md 2.6) has no record, so it is no object class, and a method that names it as a type
; is refused with `UNSUPPORTED_TYPE:<descriptor>` (section 7). A class cannot be written when its name, its superclass's name, or the
; name or the descriptor of one of its fields holds a character that 2.2 forbids. `#` is forbidden by 2.2 and allowed by JVMS 4.2.2,
; so a class file can carry it and the pinned JVM loads the class; no compiler writes one.
; Rule 4 of the class set then reads a missing record as a fact (`UwBase` has no analysed subclass, so it would look like a leaf class),
; and 2.6 closes that: an analysed class that a class that cannot be written names as its `super` is taken as one that cannot be
; written too, and so on up the superclasses.
; REJECT: `UwBase` is the superclass of `UwBase#Sub`, so `UwBase` cannot be written; `UwMid` extends `UwTop` and `UwMid#Low` extends
; `UwMid`, so both are refused (the chain goes up two levels); `UwBadFieldName` has a field called `a#b`, `UwBadFieldType` a field of
; type `Lspec/Q#;`, and `UwBadSuper` extends `spec/Bad#Super`. `readBase` also reads a field of `UwBase`, whose owner is not an
; object class (the getfield row of section 7).
; ACCEPT: `UwLeaf` is an ordinary leaf class, and `UwOther#` is a class that cannot be written and extends nothing of it. A class
; that cannot be written taints its own superclass chain, and nothing else.
.class spec/NamesUnwritableSubclass 52
.method public static passBase (Lspec/UwBase;)I
  iconst_0
  ireturn
.end
.method public static passTop (Lspec/UwTop;)I
  iconst_0
  ireturn
.end
.method public static passMid (Lspec/UwMid;)I
  iconst_0
  ireturn
.end
.method public static passBadFieldName (Lspec/UwBadFieldName;)I
  iconst_0
  ireturn
.end
.method public static passBadFieldType (Lspec/UwBadFieldType;)I
  iconst_0
  ireturn
.end
.method public static passBadSuper (Lspec/UwBadSuper;)I
  iconst_0
  ireturn
.end
.method public static readBase (Lspec/UwBase;)I
  aload_0
  getfield spec/UwBase v I
  ireturn
.end
.method public static readLeaf (Lspec/UwLeaf;)I
  aload_0
  getfield spec/UwLeaf v I
  ireturn
.end
.class spec/UwBase 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/UwBase#Sub 52
.super spec/UwBase
.method public <init> ()V
  aload_0
  invokespecial spec/UwBase <init> ()V
  return
.end
.class spec/UwTop 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/UwMid 52
.super spec/UwTop
.method public <init> ()V
  aload_0
  invokespecial spec/UwTop <init> ()V
  return
.end
.class final spec/UwMid#Low 52
.super spec/UwMid
.method public <init> ()V
  aload_0
  invokespecial spec/UwMid <init> ()V
  return
.end
.class final spec/UwBadFieldName 52
.field public a#b I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/UwBadFieldType 52
.field public f Lspec/Q#;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Bad#Super 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/UwBadSuper 52
.super spec/Bad#Super
.method public <init> ()V
  aload_0
  invokespecial spec/Bad#Super <init> ()V
  return
.end
.class spec/UwLeaf 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/UwLeaf v I
  return
.end
.class final spec/UwOther# 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
