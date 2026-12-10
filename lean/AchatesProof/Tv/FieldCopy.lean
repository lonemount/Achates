import AchatesProof.Tv.FieldMove
import AchatesProof.Tv.Building

/-! An immutable root copied into a field: the source occurrence stays, the
destination's footprint is unchanged, and every footprint after the copy was
a footprint before it. -/
namespace Sem.Tv
open Ir

/-- The heap state after copying an immutable root into a field of the
destination root, typed by the field's declaring records. -/
theorem HeapState.copy_field {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (S T : LiveRoot) (state : HeapState doc id entry receiver h st (S :: T :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (field : Field) (ho : h.get target = some (.obj cls fields))
    (hv : S.value = .ref (some source)) (hb : S.building = false)
    (hi : ImmutableReach doc h S.value) (ht : reach h T.value target)
    (access : MutableAt doc h target ∨ T.building = true ∧ T.value = .ref (some target))
    (allowed : valueClass doc cls = false ∨ receiver = some target)
    (decls : List (InstanceKey × Field)) (declarations : fieldsOf doc cls = some decls)
    (fieldType : ∀ f, (key,f) ∈ decls → f.ty = field.ty)
    (accepted : accepts doc h field.ty (.ref (some source)) = true)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
        (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st (S :: T :: roots) ∧
      ¬ Reach h source target ∧
      HeapFrame h (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
        (slotReach doc id h st) := by
  have typed := field_store_typed doc h target cls fields key field (.ref (some source)) state.typed ho
    decls declarations fieldType accepted
  have htyped := (typed_get doc _ target _ typed (heap_get_set_same h target _ _ ho)).2
  have pair := List.pairwise_cons.mp state.forest.apart
  have hns : ¬ Reach h source target := by
    intro hr
    have reached : reach h S.value target := by rw [hv]; exact hr
    rcases access with mutable | ⟨building,root⟩
    · exact hi.no_fp target ⟨reached,mutable⟩
    · exact (pair.1 T (by simp)).2.2 building target root reached
  refine ⟨state.copy_field_value S T target source cls fields key ho hv hb hi ht access allowed htyped he,
    hns,?_⟩
  apply heap_set_frame
  intro n hn eq
  subst n
  rcases access with hm | ⟨hbuild,root⟩
  · exact state.forest.slots T (by simp) target ⟨ht,hm⟩ hn
  · exact state.forest.buildingSlots T (by simp) hbuild target root hn

/-- A result origin after copying an immutable object into a field: the
footprint after the copy was a footprint before it. -/
theorem ResultOrigin.copy_field {doc : Doc} {m : Method} {e : Entry} {h : Heap}
    {target source : Nat} {cls : String} {fields : List (InstanceKey × Val)} {v : Val}
    (key : InstanceKey) (ho : h.get target = some (.obj cls fields)) (hns : ¬ Reach h source target)
    (hi : ImmutableReach doc h (.ref (some source))) (origin : ResultOrigin doc m e h v) :
    ResultOrigin doc m e (h.set target (.obj cls (replaceField fields key (.ref (some source))))) v := by
  intro n hn
  have mutable := set_mutable doc h target _ (.obj cls (replaceField fields key (.ref (some source))))
    ho rfl
  exact origin n ((field_subtree_move h target source cls fields key ho hns).immutable_footprint
    mutable hi v n hn)

end Sem.Tv
