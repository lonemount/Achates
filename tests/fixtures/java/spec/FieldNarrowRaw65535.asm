// achates-fixture
// source: jvm-spec
// feature: FieldNarrowRaw65535
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: storeRaw(Lspec/FnNarrow;)V
// method: storeParam(Lspec/FnNarrow;I)V
// method: loadAll(Lspec/FnNarrow;)I
// method: both(Lspec/FnNarrow;I)I

; `putfield` of a raw `int` into a `byte`, `short`, `char` or `boolean` field, with no `i2b`, `i2s` or `i2c` before it: JVMS 6.5
; `putfield` narrows the value to the field's type on the way in (a `boolean` field keeps the low bit: the value and 1; a `byte` the
; low 8 bits, a `short` the low 16, a `char` the low 16 as 0..65535), and `getfield` gives the stored value back as an `int`
; (sign-extended for `byte` and `short`). Java source casts first, so only a listing leaves the narrowing to the store. docs/ir-spec.md
; L32 and section 1: the narrowing of a `putfield` is the meaning of the `store`, and the lifter writes no conversion of its own.
; `storeRaw` writes the constant 65535 to the four fields (-1, -1, 65535 and 1 when read back), `storeParam` writes its argument,
; `loadAll` reads the four into one `int`, and `both` does `storeParam` and `loadAll` in one call.
.class spec/FieldNarrowRaw65535 52
.method public static storeRaw (Lspec/FnNarrow;)V
  aload_0
  ldc 65535
  putfield spec/FnNarrow b B
  aload_0
  ldc 65535
  putfield spec/FnNarrow s S
  aload_0
  ldc 65535
  putfield spec/FnNarrow c C
  aload_0
  ldc 65535
  putfield spec/FnNarrow z Z
  return
.end
.method public static storeParam (Lspec/FnNarrow;I)V
  aload_0
  iload_1
  putfield spec/FnNarrow b B
  aload_0
  iload_1
  putfield spec/FnNarrow s S
  aload_0
  iload_1
  putfield spec/FnNarrow c C
  aload_0
  iload_1
  putfield spec/FnNarrow z Z
  return
.end
.method public static loadAll (Lspec/FnNarrow;)I
  aload_0
  getfield spec/FnNarrow b B
  bipush 31
  imul
  aload_0
  getfield spec/FnNarrow s S
  iadd
  bipush 31
  imul
  aload_0
  getfield spec/FnNarrow c C
  iadd
  bipush 31
  imul
  aload_0
  getfield spec/FnNarrow z Z
  iadd
  ireturn
.end
.method public static both (Lspec/FnNarrow;I)I
  aload_0
  iload_1
  invokestatic spec/FieldNarrowRaw65535 storeParam (Lspec/FnNarrow;I)V
  aload_0
  invokestatic spec/FieldNarrowRaw65535 loadAll (Lspec/FnNarrow;)I
  ireturn
.end
.class final spec/FnNarrow 52
.field public b B
.field public s S
.field public c C
.field public z Z
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
