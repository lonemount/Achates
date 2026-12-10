// achates-fixture
// source: jvm-spec
// feature: FieldSameNameTypes
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: readOne(Lspec/FsOne;)J
// method: writeOne(Lspec/FsOne;I)V
// method: readStatic(Lspec/FsStatic;)I
// method: passTwo(Lspec/FsTwo;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/FsTwo;
// evidence: none
// method: readTwoInt(Lspec/FsTwo;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/FsTwo;, UNSUPPORTED_INSN:getfield
// evidence: none
// method: readTwoLong(Lspec/FsTwo;)J
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/FsTwo;, UNSUPPORTED_INSN:getfield
// evidence: none

; JVMS 4.5 lets a class declare two fields of one name when their descriptors differ (`x` as `I` and as `J`); a field is found by
; name and descriptor together (JVMS 5.4.3.2). Java source cannot write it, so the cases are assembled. The IR names a field by its name
; alone (docs/ir-spec.md 2.6: field names are unique within a record, V-CLS-1), so the lifter cannot write a record for such a class: it
; "cannot be written" when two instance fields have the same name, even with different descriptors. It has no record, is no object
; class, and a method that names it as a type, or reads a field of it, is refused (section 7).
; REJECT: `FsTwo` has `x I` and `x J`. `passTwo` only takes it; `readTwoInt` and `readTwoLong` also read one of the two fields, a
; `getfield` whose owner is not an object class.
; ACCEPT, the two near-misses: `FsOne` has `x I` and `y J` (different names, the same descriptors), and `FsStatic` has an instance
; field `x I` and a static field `x J`; the static field is not in the record (2.6), so the instance fields are unique by name.
; The static field is never read or written here.
.class spec/FieldSameNameTypes 52
.method public static readOne (Lspec/FsOne;)J
  aload_0
  getfield spec/FsOne x I
  i2l
  aload_0
  getfield spec/FsOne y J
  ladd
  lreturn
.end
.method public static writeOne (Lspec/FsOne;I)V
  aload_0
  iload_1
  putfield spec/FsOne x I
  aload_0
  iload_1
  i2l
  putfield spec/FsOne y J
  return
.end
.method public static readStatic (Lspec/FsStatic;)I
  aload_0
  getfield spec/FsStatic x I
  ireturn
.end
.method public static passTwo (Lspec/FsTwo;)I
  iconst_0
  ireturn
.end
.method public static readTwoInt (Lspec/FsTwo;)I
  aload_0
  getfield spec/FsTwo x I
  ireturn
.end
.method public static readTwoLong (Lspec/FsTwo;)J
  aload_0
  getfield spec/FsTwo x J
  lreturn
.end
.class final spec/FsOne 52
.field public x I
.field public y J
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/FsStatic 52
.field public x I
.field public static x J
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/FsTwo 52
.field public x I
.field public x J
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
