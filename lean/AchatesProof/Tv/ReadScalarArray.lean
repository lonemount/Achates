import AchatesProof.Tv.AccessInvariant
import AchatesProof.Tv.StoreFrame

/-! Independent scalar-array read facts. A readable scalar array need not
avoid a protected slot, and these facts never grant permission to write it.
Every tag fact comes from an actual evaluator/binder or a stored array. -/
namespace Sem.Tv
open Ir

/-- An ordinary safe value or a scalar array readable without forwarding a
reference to a protected object. The two cases need not be disjoint. -/
def ReadArray (h : Heap) (scope : Nat → Prop) (raw : Val) : Prop :=
  Avoids h scope raw ∨ ∃ n elem a,
    raw = .ref (some n) ∧ h.get n = some (.arr elem a) ∧ ScalarArray a

theorem ReadArray.widen {h : Heap} {scope : Nat → Prop} {raw : Val}
    (readable : ReadArray h scope raw) : ReadArray h scope (widen raw) := by
  rcases readable with safe | ⟨n,elem,a,eq,stored,scalar⟩
  · exact Or.inl safe.widen
  · subst raw
    exact Or.inr ⟨n,elem,a,rfl,stored,scalar⟩

/-- A protected scalar array is unchanged by the frame. An unprotected one
has no descendants, so the ordinary avoidance transport suffices. -/
theorem ReadArray.transport {before after : Heap} {scope : Nat → Prop} {raw : Val}
    (readable : ReadArray before scope raw) (frame : HeapFrame before after scope)
    (transport : ∀ v, Avoids before scope v → Avoids after scope v) :
    ReadArray after scope raw := by
  rcases readable with safe | ⟨n,elem,a,eq,stored,scalar⟩
  · exact Or.inl (transport raw safe)
  · by_cases inside : scope n
    · exact Or.inr ⟨n,elem,a,eq,(frame n inside).trans stored,scalar⟩
    · apply Or.inl
      apply transport raw
      intro x reached
      rw [eq] at reached
      exact (scalarArray_reach before n elem a stored scalar x reached) ▸ inside

/-- Restore a saved caller-local read fact to the original protection scope
before passing it through a callee's independent certificate. -/
theorem ReadArray.original {original current : Heap} {scope : Nat → Prop} {raw : Val}
    (readable : ReadArray current scope raw) (closed : ScopeClosed original scope)
    (frame : HeapFrame original current scope) : ReadArray original scope raw := by
  rcases readable with safe | ⟨n,elem,a,eq,stored,scalar⟩
  · exact Or.inl (avoids_original original current scope closed raw safe)
  · by_cases inside : scope n
    · exact Or.inr ⟨n,elem,a,eq,(frame n inside).symm.trans stored,scalar⟩
    · apply Or.inl
      apply avoids_original original current scope closed raw _
      intro x reached
      rw [eq] at reached
      exact (scalarArray_reach current n elem a stored scalar x reached) ▸ inside

/-- The runtime descriptor check certifies scalar storage, even on an input
for which no model abstraction exists. -/
theorem ReadArray.of_accepts (doc : Doc) (h : Heap) (scope : Nat → Prop)
    (elem : Ty) (raw : Val) (scalar : elem.isRef = false)
    (accepted : accepts doc h (.arr elem) raw = true) : ReadArray h scope raw := by
  cases raw <;> try cases accepted
  case ref r =>
    cases r with
    | none => exact Or.inl (by intro n reached; cases reached)
    | some n =>
      simp only [accepts] at accepted
      split at accepted
      · cases accepted
      · cases stored : h.get n with
        | none => simp only [stored] at accepted; cases accepted
        | some obj =>
          cases obj with
          | obj _ _ => simp only [stored] at accepted; cases accepted
          | arr actual a =>
            simp only [stored,Bool.and_eq_true] at accepted
            rcases accepted with ⟨same,typed⟩
            have same := ty_beq_eq actual elem same
            subst elem
            refine Or.inr ⟨n,actual,a,rfl,stored,?_⟩
            cases a <;> simp only [ScalarArray]
            cases actual <;> simp_all only [Ty.isRef,Arr.typeOk,Bool.true_eq_false,Bool.false_eq_true]

/-- Successful element reads from this readable source never grant access
to a protected reference. The scalar case is checked against actual storage. -/
theorem ReadArray.element (doc : Doc) (s : St) (scope : Nat → Prop)
    (name : String) (raw : Val) (value : Val) (index : Ir.Expr)
    (source : lookup s.locals name = some raw) (readable : ReadArray s.heap scope raw)
    (read : readPlace doc s (.elem (.local name) index) = some value) :
    Avoids s.heap scope value := by
  cases value <;> try { intro n reached; cases reached }
  case ref r =>
    cases r with
    | none => intro n reached; cases reached
    | some child =>
      obtain ⟨⟨n,ty,a⟩,array,read⟩ := Option.bind_eq_some_iff.mp read
      obtain ⟨iv,_,read⟩ := Option.bind_eq_some_iff.mp read
      cases iv with
      | int i =>
        obtain ⟨out,loaded,read⟩ := Option.bind_eq_some_iff.mp read
        have eq : out = .ref (some child) := by
          cases ty with
          | arr elem =>
            dsimp only at read
            split at read
            · exact Option.some.inj read
            · cases read
          | _ => exact Option.some.inj read
        subst out
        obtain ⟨xs,rfl,selected⟩ := arrLoad_reference a i (some child) loaded
        obtain ⟨key,eq,looked,stored⟩ := arrayAt_inv s (.local name) n ty (.refs xs) array
        cases eq
        have same := Option.some.inj (source.symm.trans looked)
        subst raw
        rcases readable with safe | ⟨other,elem,a,eq,scalarStored,scalar⟩
        · exact avoids_elem s.heap scope n ty xs i.toNat (some child) stored selected safe
        · have same : n = other := Option.some.inj (Val.ref.inj eq)
          subst other
          have same := Option.some.inj (stored.symm.trans scalarStored)
          cases same
          cases scalar
      | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases read

end Sem.Tv
