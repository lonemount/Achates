import AchatesProof.Tv.MoveStore
import AchatesProof.Tv.Move
import AchatesProof.Tv.SiblingFrame

/-! A reference move into a field of an owned object: the field write, the
destination root's readiness and the heap state after the move, and the read
and result origins and the moved source's path afterwards. The source tree
becomes the field's child; the source occurrence leaves the forest. -/
namespace Sem.Tv
open Ir

/-- A reference field takes the stored reference unchanged. -/
theorem field_write_ref (doc : Doc) (h : Heap) (ty : Ty) (old : Val) (r : Option Nat)
    (reference : ty.isRef = true) (accepted : accepts doc h ty old = true) :
    fieldWrite ty old (.ref r) = some (.ref r) := by
  cases ty <;> simp only [Ty.isRef,Bool.false_eq_true] at reference <;>
    cases old <;> simp_all [accepts,fieldWrite,Java.putfield_def,JField.storeField,pureValue]

/-- The checked store of a reference into a field: the object's slot takes the
stored identity, whatever local spelling the stored value has. -/
theorem field_move_store (doc : Doc) (s : St) (base : Place) (cls name : String) (n : Nat)
    (actual : String) (fields : List (InstanceKey × Val)) (f : Field) (old v : Val) (source : Nat)
    (hf : objectField doc s base cls name = some (n,actual,fields,f,old))
    (reference : f.ty.isRef = true) (oldAccepted : accepts doc s.heap f.ty old = true)
    (identity : v = .ref (some source)) (accepted : accepts doc s.heap f.ty (.ref (some source)) = true) :
    storePlace doc s (.field base cls name) v =
      some {s with heap := s.heap.set n (.obj actual (replaceField fields (cls,name) (.ref (some source))))} := by
  subst identity
  exact store_field doc s base cls name n actual fields f old _ _ hf
    (field_write_ref doc s.heap f.ty old (some source) reference oldAccepted) accepted

/-- The field move as a one-edge subtree move. -/
theorem field_subtree_move (h : Heap) (target source : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (ho : h.get target = some (.obj cls fields)) (hns : ¬ Reach h source target) :
    SubtreeMove h (h.set target (.obj cls (replaceField fields key (.ref (some source))))) target
      (.field key) source :=
  ⟨field_move_edges h target cls fields key source ho,
    heap_set_reach_frame h target _ (.ref (some source)) hns⟩

theorem RootReady.move_field {doc : Doc} {h : Heap} {target source : Nat} {cls : String}
    {fields : List (InstanceKey × Val)} {key : InstanceKey} (T S : LiveRoot)
    (ho : h.get target = some (.obj cls fields))
    (hT : RootReady doc h T) (hS : RootReady doc h S) (hv : S.value = .ref (some source))
    (htarget : reach h T.value target) (hns : ¬ Reach h source target)
    (hsb : S.building = false) :
    RootReady doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) T := by
  let h' := h.set target (.obj cls (replaceField fields key (.ref (some source))))
  have move : SubtreeMove h h' target (.field key) source := field_subtree_move h target source cls fields key ho hns
  refine ⟨hT.1,?_⟩
  intro m hm
  rcases move.reachable T.value m hm with old | ⟨_,fromSource⟩
  · by_cases hmt : m = target
    · subst m
      rw [heap_get_set_same h target _ _ ho]
      intro decls k f hd hf hr hn hb
      have ready := hT.2 target htarget
      simp only [ho] at ready
      rw [lookup_replaceField]
      by_cases hk : k = key
      · subst k
        cases hl : lookup fields key with
        | none => simp
        | some v => simp
      · simpa only [beq_iff_eq,hk,↓reduceIte] using ready decls k f hd hf hr hn hb
    · have same : h'.get m = h.get m := by
        simp only [h',heap_get_set,beq_iff_eq,hmt,↓reduceIte]
      rw [same]
      exact hT.2 m old
  · have hmt : m ≠ target := fun e => hns (e ▸ fromSource)
    have same : h'.get m = h.get m := by
      simp only [h',heap_get_set,beq_iff_eq,hmt,↓reduceIte]
    rw [same]
    have ready := hS.2 m (by rw [hv]; exact fromSource)
    cases hg : h.get m with
    | none => trivial
    | some obj =>
      rw [hg] at ready
      cases obj with
      | arr e a => cases a <;> exact ready
      | obj c fs =>
        intro decls k f hd hf hr hn _
        exact ready decls k f hd hf hr hn (Or.inl hsb)

/-- The heap state after moving a source root into a field of an owned
object of the destination root: the source occurrence leaves the forest; its
tree avoided the destination object; the read slots are framed. -/
theorem HeapState.move_field {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (S T : LiveRoot) (state : HeapState doc id entry receiver h st (S :: T :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (field : Field) (ho : h.get target = some (.obj cls fields)) (hc : valueClass doc cls = false)
    (hv : S.value = .ref (some source)) (hsource : MutableAt doc h source)
    (htarget : reach h T.value target)
    (decls : List (InstanceKey × Field)) (declarations : fieldsOf doc cls = some decls)
    (fieldType : ∀ f, (key,f) ∈ decls → f.ty = field.ty)
    (accepted : accepts doc h field.ty (.ref (some source)) = true)
    (hsb : S.building = false)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
        (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st (T :: roots) ∧
      ¬ Reach h source target ∧
      HeapFrame h (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
        (slotReach doc id h st) ∧
      Tree doc h T.value := by
  have mutable : MutableAt doc h target := by simpa only [MutableAt,ho] using hc
  have hT : T ∈ S :: T :: roots := by simp
  have hS : S ∈ S :: T :: roots := by simp
  have apart := (List.pairwise_cons.mp state.forest.apart).1 T (by simp)
  have hns : ¬ Reach h source target := by
    intro hr
    exact apart.1 target ⟨by rw [hv]; exact hr,mutable⟩ ⟨htarget,mutable⟩
  have hready := RootReady.move_field (key := key) T S ho (state.forest.ready T hT)
    (state.forest.ready S hS) hv htarget hns hsb
  have typed := field_store_typed doc h target cls fields key field (.ref (some source)) state.typed ho
    decls declarations fieldType accepted
  have htyped := (typed_get doc _ target _ typed (heap_get_set_same h target _ _ ho)).2
  refine ⟨state.move_field_subtree S T target source cls fields key ho hc hv hsource htarget
      htyped hready he,hns,?_,state.forest.trees T hT⟩
  apply heap_set_frame
  intro n hn heq
  subst n
  exact state.forest.slots T hT target ⟨htarget,mutable⟩ hn

/-- A read origin after the move: what the value now reaches it reached
before, or the source reached, and both avoided the protected slots. -/
theorem ReadSafe.move_field {doc : Doc} {id : String} {entry : Entry} {h : Heap}
    {target source : Nat} {cls : String} {fields : List (InstanceKey × Val)} {raw : Val}
    (key : InstanceKey) (ho : h.get target = some (.obj cls fields)) (hns : ¬ Reach h source target)
    (safe : ReadSafe doc id entry h raw)
    (sourceSafe : ReadSafe doc id entry h (.ref (some source))) :
    ReadSafe doc id entry (h.set target (.obj cls (replaceField fields key (.ref (some source))))) raw := by
  refine ⟨fun m hm => ?_⟩
  rcases (field_subtree_move h target source cls fields key ho hns).reachable raw m hm with
    old | ⟨_,fromSource⟩
  · exact safe.avoids m old
  · exact sourceSafe.avoids m fromSource

/-- A result origin after the move, by the same two footprints. -/
theorem ResultOrigin.move_field {doc : Doc} {m : Method} {e : Entry} {h : Heap}
    {target source : Nat} {cls : String} {fields : List (InstanceKey × Val)} {v : Val}
    (key : InstanceKey) (ho : h.get target = some (.obj cls fields)) (hns : ¬ Reach h source target)
    (origin : ResultOrigin doc m e h v)
    (sourceOrigin : ResultOrigin doc m e h (.ref (some source))) :
    ResultOrigin doc m e (h.set target (.obj cls (replaceField fields key (.ref (some source))))) v := by
  intro n hn
  have mutable := set_mutable doc h target _ (.obj cls (replaceField fields key (.ref (some source))))
    ho rfl
  rcases (field_subtree_move h target source cls fields key ho hns).footprint mutable v n hn with
    old | ⟨_,fromSource⟩
  · exact origin n old
  · exact sourceOrigin n fromSource

/-- The moved source's path from the destination root, in the post-heap. -/
theorem RootPath.moved_field_source {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {target source : Nat} {cls : String}
    {fields : List (InstanceKey × Val)} {key : InstanceKey} {old : Val}
    (ho : h.get target = some (.obj cls fields))
    (occurrence : roots[index]? = some root) (htarget : reach h root.value target)
    (present : lookup fields key = some old) :
    RootPath doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) roots index root
      (.ref (some source)) := by
  refine ⟨occurrence,?_⟩
  intro m hm
  let h' := h.set target (.obj cls (replaceField fields key (.ref (some source))))
  have edge : Edge h' target (.field key) source := by
    simp only [h',Edge,heap_get_set_same h target _ _ ho,lookup_replaceField,BEq.rfl,↓reduceIte,
      present,Option.map_some]
  cases hroot : root.value with
  | ref r =>
    cases r with
    | none => rw [hroot] at htarget; exact False.elim htarget
    | some rootAddress =>
      rw [hroot] at htarget
      simp only [reach] at htarget ⊢
      have toTarget := reach_set_target h target (.obj cls (replaceField fields key (.ref (some source))))
        rootAddress htarget
      exact reach_trans h' rootAddress source m (Reach.step toTarget _ edge) hm
  | _ => rw [hroot] at htarget; exact False.elim htarget

/-- The moved field reads the source identity. -/
theorem moved_field_slot (fields : List (InstanceKey × Val)) (key : InstanceKey) (old : Val) (source : Nat)
    (present : lookup fields key = some old) :
    lookup (replaceField fields key (.ref (some source))) key = some (.ref (some source)) := by
  simp only [lookup_replaceField,BEq.rfl,↓reduceIte,present,Option.map_some]

end Sem.Tv
