import AchatesExec.Java.Array

/-!
# Primitive `System.arraycopy` (IR 7.2; ownership 5.2; naming, JDK models)

The two operands have one element type; E2 restricts the instantiations to the
six primitive types. Null precedes every range error. Array lengths are at most
2147483647, so a negative int's unsigned reading exceeds any valid position or
remaining length. Positions are checked before natural subtraction. The proof
in `AchatesProof.Jdk` equates these tests with signed mathematical ranges.

The source slice is a saved value. Splicing it into the destination copies the
original cells even when both arguments are one path and their ranges overlap.
Success returns only the updated destination reference. All errors precede it.
-/

namespace Jdk.System

/-- Copy a primitive source slice into the destination, with JVM parameter order. -/
sealed def arraycopy {α : Type} (src : JArrayRef α) (srcPos : JInt)
    (dst : JArrayRef α) (dstPos length : JInt) : JResult (JArrayRef α) :=
  match src, dst with
  | some source, some dest =>
    if h : srcPos.toNat ≤ source.val.length ∧ dstPos.toNat ≤ dest.val.length ∧
        length.toNat ≤ source.val.length - srcPos.toNat ∧
        length.toNat ≤ dest.val.length - dstPos.toNat then
      let saved := (source.val.drop srcPos.toNat).take length.toNat
      .ok (some ⟨dest.val.take dstPos.toNat ++ saved ++
        dest.val.drop (dstPos.toNat + length.toNat), by
          have := dest.property
          simp only [saved, List.length_append, List.length_take, List.length_drop]
          omega⟩)
    else .throw JExn.arrayIndexOutOfBoundsException
  | _, _ => .throw JExn.nullPointerException

end Jdk.System
