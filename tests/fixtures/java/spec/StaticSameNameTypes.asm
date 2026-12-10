// achates-fixture
// source: jvm-spec
// feature: StaticSameNameTypes
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: readInts(I)I
// method: readLongs(I)J
// method: lengths()I

; JVMS 4.5 and 5.4.3.2: a class may declare two fields of one name when their descriptors differ, and a field is found by name
; and descriptor together. docs/ir-spec.md 2.7: a constant's key is the triple (class, name, type), never a field name alone; L38.1
; looks for a field "with that name and descriptor" and L38.4 resolves the getter by name and descriptor. `Pair` declares two static
; final fields `T`, an `int[]` of {10, 20} and a `long[]` of {1000, 2000, 3000}. Java source cannot write it, so the class is
; assembled. A reader of `T` as `[I` must get the ints and a reader of `T` as `[J` the longs, and the lengths (2 and 3) differ
; so that a lookup by name alone shows in the result. The two fields are not instance fields, so the class is not one that
; "cannot be written" (2.6).
.class spec/StaticSameNameTypes 52
.method public static readInts (I)I
  getstatic spec/SnPair T [I
  iload_0
  iaload
  ireturn
.end
.method public static readLongs (I)J
  getstatic spec/SnPair T [J
  iload_0
  laload
  lreturn
.end
.method public static lengths ()I
  getstatic spec/SnPair T [I
  arraylength
  getstatic spec/SnPair T [J
  arraylength
  bipush 10
  imul
  iadd
  ireturn
.end
.class final spec/SnPair 52
.field static final T [I
.field static final T [J
.method static <clinit> ()V
  iconst_2
  newarray int
  dup
  iconst_0
  bipush 10
  iastore
  dup
  iconst_1
  bipush 20
  iastore
  putstatic spec/SnPair T [I
  iconst_3
  newarray long
  dup
  iconst_0
  ldc 1000L
  lastore
  dup
  iconst_1
  ldc 2000L
  lastore
  dup
  iconst_2
  ldc 3000L
  lastore
  putstatic spec/SnPair T [J
  return
.end
