import AchatesProof.Tv.ReadBoundary

/-! A finite entry certificate inserts scalar occurrences in one pass.
Reference occurrences keep their order and multiplicity. No scalar insertion
permutes an already enlarged forest or scans its prefix. -/
namespace Sem.Tv
open Ir

inductive RootInterleave : List LiveRoot → List LiveRoot → Prop
  | nil : RootInterleave [] []
  | root (r : LiveRoot) (roots expanded : List LiveRoot)
      (tail : RootInterleave roots expanded) : RootInterleave (r::roots) (r::expanded)
  | scalar (v : Val) (nullable : Bool) (roots expanded : List LiveRoot)
      (scalar : scalarValue v = true) (tail : RootInterleave roots expanded) :
      RootInterleave roots (⟨v,nullable,false⟩::expanded)

theorem RootInterleave.member {roots expanded : List LiveRoot}
    (inserted : RootInterleave roots expanded) (r : LiveRoot) (member : r ∈ expanded) :
    r ∈ roots ∨ (scalarValue r.value = true ∧ r.building = false) := by
  induction inserted with
  | nil => cases member
  | root head roots expanded tail ih =>
    rcases List.mem_cons.mp member with rfl | member
    · exact Or.inl (List.mem_cons_self)
    · rcases ih member with old | scalar
      · exact Or.inl (List.mem_cons_of_mem head old)
      · exact Or.inr scalar
  | scalar value nullable roots expanded scalar tail ih =>
    rcases List.mem_cons.mp member with rfl | member
    · exact Or.inr ⟨scalar,rfl⟩
    · exact ih member

theorem scalar_rootsApart (doc : Doc) (h : Heap) (a b : LiveRoot)
    (scalar : scalarValue b.value = true) (built : b.building = false) : RootsApart doc h a b := by
  have empty := scalar_noReach h b.value scalar
  refine ⟨fun n _ footprint => empty n footprint.1,?_,?_⟩
  · intro _ n _; exact empty n
  · rw [built]; intro impossible; cases impossible

theorem Forest.interleave {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots expanded : List LiveRoot}
    (inserted : RootInterleave roots expanded) (forest : Forest doc id entry receiver h st roots) :
    Forest doc id entry receiver h st expanded := by
  induction inserted with
  | nil => exact forest
  | root r roots expanded tail ih =>
    have head : r ∈ r::roots := List.mem_cons_self
    have rest := ih (forest.restrict (List.sublist_cons_self r roots))
    apply rest.cons r (forest.trees r head) _ (forest.slots r head) (forest.ready r head)
      (forest.building r head) (forest.buildingSlots r head)
    intro q member
    rcases tail.member q member with original | ⟨scalar,built⟩
    · exact (List.pairwise_cons.mp forest.apart).1 q original
    · exact scalar_rootsApart doc h r q scalar built
  | scalar value nullable roots expanded scalar tail ih =>
    exact forest_insert_scalar doc id entry receiver h st [] expanded value nullable (ih forest) scalar

end Sem.Tv
