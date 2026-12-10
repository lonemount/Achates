import AchatesExec.Java.Array

/-!
# Whole-array `Arrays.fill` and primitive `Arrays.copyOf` (IR 7.2)

Only the six whole-array fills and six copies are admitted. Each public model
is sealed. The generic list plumbing is outside the model namespaces, as the
existing `JArray` helpers are; generated code never calls it directly.

A fill returns the updated array reference. A copy returns a fresh footprint
(including equal and zero lengths), represented by a value with the requested
length, a copied prefix, and zero padding. Null is tested before the requested
length. Negative lengths read unsigned exceed 2147483647 and are refused;
nonnegative int lengths fit that bound. No length is clamped.
-/

namespace JArray

/-- Whole-array fill, with null checked before any update. -/
def jdkFill {α : Type} (a : JArrayRef α) (value : α) : JResult (JArrayRef α) :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr => .ok (some ⟨List.replicate arr.val.length value, by simpa using arr.property⟩)

/-- A copy of exactly the requested length, preserving the prefix and padding with zero. -/
def jdkCopyOf {α : Type} (a : JArrayRef α) (newLength : JInt) (zero : α) :
    JResult (JArrayRef α) :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr =>
    if h : newLength.toNat ≤ 2147483647 then
      .ok (some ⟨arr.val.take newLength.toNat ++
        List.replicate (newLength.toNat - arr.val.length) zero, by
          simp only [List.length_append, List.length_take, List.length_replicate]
          omega⟩)
    else .throw JExn.negativeArraySizeException

end JArray

namespace Jdk.Arrays

/-- Whole-array fill of `[I`; the value has its descriptor boundary type. -/
sealed def fill_i (a : JArrayRef JInt) (value : JInt) : JResult (JArrayRef JInt) :=
  JArray.jdkFill a value

/-- Fresh copy of `[I`, truncated or padded with its element zero. -/
sealed def copyOf_i (a : JArrayRef JInt) (newLength : JInt) : JResult (JArrayRef JInt) :=
  JArray.jdkCopyOf a newLength 0#32

/-- Whole-array fill of `[J`; the value has its descriptor boundary type. -/
sealed def fill_j (a : JArrayRef JLong) (value : JLong) : JResult (JArrayRef JLong) :=
  JArray.jdkFill a value

/-- Fresh copy of `[J`, truncated or padded with its element zero. -/
sealed def copyOf_j (a : JArrayRef JLong) (newLength : JInt) : JResult (JArrayRef JLong) :=
  JArray.jdkCopyOf a newLength 0#64

/-- Whole-array fill of `[B`; the value has its descriptor boundary type. -/
sealed def fill_b (a : JArrayRef JByte) (value : JByte) : JResult (JArrayRef JByte) :=
  JArray.jdkFill a value

/-- Fresh copy of `[B`, truncated or padded with its element zero. -/
sealed def copyOf_b (a : JArrayRef JByte) (newLength : JInt) : JResult (JArrayRef JByte) :=
  JArray.jdkCopyOf a newLength 0#8

/-- Whole-array fill of `[S`; the value has its descriptor boundary type. -/
sealed def fill_s (a : JArrayRef JShort) (value : JShort) : JResult (JArrayRef JShort) :=
  JArray.jdkFill a value

/-- Fresh copy of `[S`, truncated or padded with its element zero. -/
sealed def copyOf_s (a : JArrayRef JShort) (newLength : JInt) : JResult (JArrayRef JShort) :=
  JArray.jdkCopyOf a newLength 0#16

/-- Whole-array fill of `[C`; the value has its descriptor boundary type. -/
sealed def fill_c (a : JArrayRef JChar) (value : JChar) : JResult (JArrayRef JChar) :=
  JArray.jdkFill a value

/-- Fresh copy of `[C`, truncated or padded with its element zero. -/
sealed def copyOf_c (a : JArrayRef JChar) (newLength : JInt) : JResult (JArrayRef JChar) :=
  JArray.jdkCopyOf a newLength 0#16

/-- Whole-array fill of `[Z`; the value has its descriptor boundary type. -/
sealed def fill_z (a : JArrayRef Bool) (value : Bool) : JResult (JArrayRef Bool) :=
  JArray.jdkFill a value

/-- Fresh copy of `[Z`, truncated or padded with its element zero. -/
sealed def copyOf_z (a : JArrayRef Bool) (newLength : JInt) : JResult (JArrayRef Bool) :=
  JArray.jdkCopyOf a newLength false

end Jdk.Arrays
