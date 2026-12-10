import AchatesProof.Tv.Subtree
import AchatesProof.Tv.ArrayParent
import AchatesProof.Tv.StoreView
import AchatesProof.Tv.AbsFrame
import AchatesProof.Tv.ReadOrigin
import AchatesProof.Tv.ResultBoundary

/-! A reference move into an array slot: the store equation, the written
array's typing, its root's readiness and the destination's abstraction after
the move. The source tree becomes the slot's child; no identity is copied,
and every other slot keeps its abstraction by the destination's tree. -/
namespace Sem.Tv
open Ir

/-- The reference storage of an array whose element tag is an array type. -/
def refValues : Arr → JArray (Option Nat)
  | .refs rs => rs
  | _ => ⟨[],by decide⟩

theorem array_storage_refs {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (t : Ty) (tag : elem = .arr t) :
    a = .refs (refValues a) := by
  have ht := view.typeOk
  subst elem
  cases a <;> simp_all [Arr.typeOk,refValues]

/-- The IR's element store of a reference, at the checked bound and with the
semantics' acceptance of the stored array. -/
theorem array_move_store {α : Type} [Abs α] (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (model : JArrayRef α) (n : Nat) (elem t : Ty) (a : Arr) (xs : JArray α)
    (i : JInt) (value : Val) (source : Nat)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .arr t)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (bound : i.toNat < xs.val.length) (identity : value = .ref (some source))
    (accepted : accepts doc s.heap (.arr t) (.ref (some source)) = true) :
    storePlace doc s (.elem p index) value =
      some {s with heap := s.heap.set n (.arr (.arr t) (.refs ((refValues a).withElem i.toNat (some source))))} := by
  subst value
  have storage := array_storage_refs view t tag
  have length := mapM_length _ _ _ view.pairwise
  subst elem
  generalize refValues a = rs at storage ⊢
  subst storage
  simp only [Arr.values,List.length_map] at length
  apply store_elem_ref doc s p index n t (.refs rs) _ i (.ref (some source)) base hi _ accepted
  have checked : i.toNat < rs.nElems := by
    simp only [JArray.nElems,length]
    exact bound
  simp only [Arr.store,Java.checkIndex_def,checked,↓reduceIte,pureValue]
  rfl

/-- A reference array's view with its tag and storage stated as such. -/
theorem ArrayFacts.as_refs {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (t : Ty) (tag : elem = .arr t) :
    ArrayFacts doc h raw model n (.arr t) (.refs (refValues a)) xs := by
  have storage := array_storage_refs view t tag
  subst elem
  rw [← storage]
  exact view

theorem RootPath.reaches_view {α : Type} [Abs α] {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty}
    {a : Arr} {xs : JArray α} (path : RootPath doc h roots index root raw)
    (view : ArrayFacts doc h raw model n elem a xs) : reach h root.value n :=
  path.reached n (by rw [view.raw]; exact Reach.refl)

/-- The moved slot of the written array holds the source identity. -/
theorem refs_withElem_slot (rs : JArray (Option Nat)) (index source : Nat) (bound : index < rs.val.length) :
    (Arr.refs (rs.withElem index (some source))).values[index]? = some (.ref (some source)) := by
  simp [Arr.values,JArray.withElem,bound]

theorem ArrayFacts.move_slot {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {t : Ty} {rs : JArray (Option Nat)} {xs : JArray α}
    (view : ArrayFacts doc h raw model n (.arr t) (.refs rs) xs) (index source : Nat)
    (bound : index < xs.val.length) :
    (Arr.refs (rs.withElem index (some source))).values[index]? = some (.ref (some source)) := by
  have length := mapM_length _ _ _ view.pairwise
  simp only [Arr.values,List.length_map] at length
  exact refs_withElem_slot rs index source (length ▸ bound)

theorem ArrayFacts.refs_bound {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {t : Ty} {rs : JArray (Option Nat)} {xs : JArray α}
    (view : ArrayFacts doc h raw model n (.arr t) (.refs rs) xs) (index : Nat)
    (bound : index < xs.val.length) : index < rs.val.length := by
  have length := mapM_length _ _ _ view.pairwise
  simp only [Arr.values,List.length_map] at length
  exact length ▸ bound

/-- Another slot of the moved array keeps its value. -/
theorem moved_other_slot (a : Arr) (j k source : Nat) (v : Val)
    (storage : a = .refs (refValues a)) (hne : k ≠ j) (slot : a.values[k]? = some v) :
    (Arr.refs ((refValues a).withElem j (some source))).values[k]? = some v := by
  rw [storage] at slot
  simp only [Arr.values,JArray.withElem,List.map_set,List.getElem?_set_ne (Ne.symm hne)] at slot ⊢
  exact slot

/-- The model reads the moved slot as the source's abstraction. -/
theorem aaload_moved {α : Type} (xs : JArray (JArrayRef α)) (i : JInt) (m : JArrayRef α)
    (bound : i.toNat < xs.val.length) :
    Java.aaload (some (xs.withElem i.toNat m)) i = .ok m := by
  have inside : i.toNat < (xs.withElem i.toNat m).nElems := by
    simp only [JArray.nElems,JArray.withElem,List.length_set]
    exact bound
  rw [AchatesProof.Array.aaload_ok _ i inside]
  simp [JArray.withElem]

theorem ty_arr_ne (t : Ty) : Ty.arr t ≠ t := by
  intro same
  have := congrArg sizeOf same
  simp at this

/-- The moved array's object is typed in the post-heap: every old element
was accepted, and the stored identity is accepted by the slot's tag. -/
theorem refs_move_typed (doc : Doc) (h : Heap) (n source : Nat) (t : Ty)
    (rs : JArray (Option Nat)) (i : Nat)
    (ht : h.typed doc) (ho : h.get n = some (.arr (.arr t) (.refs rs)))
    (accepted : accepts doc h (.arr t) (.ref (some source)) = true) :
    ObjectTyped doc (h.set n (.arr (.arr t) (.refs (rs.withElem i (some source)))))
      (.arr (.arr t) (.refs (rs.withElem i (some source)))) := by
  have tags : TagsPreserved h (h.set n (.arr (.arr t) (.refs (rs.withElem i (some source))))) :=
    set_tags h n _ _ ho ⟨rfl,fun ty => by cases ty <;> rfl,
      by simp only [Arr.values,List.length_map]; exact (List.length_set ..).symm⟩
  refine ⟨by simp [Arr.typeOk],?_⟩
  intro v hv
  apply accepts_of_tags doc h _ _ v tags
  simp only [Arr.values,JArray.withElem,List.mem_map] at hv
  obtain ⟨x,hx,rfl⟩ := hv
  rcases List.mem_or_eq_of_mem_set hx with old | rfl
  · exact (typed_get doc h n _ ht ho).2.2 (.ref x) (by simp only [Arr.values,List.mem_map]; exact ⟨x,old,rfl⟩)
  · exact accepted

/-- The destination root stays ready: the written slot holds the source, the
other slots and the source tree are unchanged. -/
theorem RootReady.move_elem {doc : Doc} {h : Heap} {target source index : Nat} {elem : Ty}
    {rs : JArray (Option Nat)} (T S : LiveRoot)
    (ho : h.get target = some (.arr elem (.refs rs)))
    (hT : RootReady doc h T) (hS : RootReady doc h S) (hv : S.value = .ref (some source))
    (htarget : reach h T.value target) (hns : ¬ Reach h source target)
    (hsb : S.building = false) :
    RootReady doc (h.set target (.arr elem (.refs (rs.withElem index (some source))))) T := by
  let h' := h.set target (.arr elem (.refs (rs.withElem index (some source))))
  have move : SubtreeMove h h' target (.elem index) source :=
    ⟨elem_move_edges h target elem rs index source ho,
      heap_set_reach_frame h target _ (.ref (some source)) hns⟩
  refine ⟨hT.1,?_⟩
  intro m hm
  rcases move.reachable T.value m hm with old | ⟨_,fromSource⟩
  · by_cases hmt : m = target
    · subst m
      rw [heap_get_set_same h target _ _ ho]
      intro x hx
      rcases List.mem_or_eq_of_mem_set hx with hold | rfl
      · have ready := hT.2 target htarget
        simp only [ho] at ready
        exact ready x hold
      · simp
    · have same : h'.get m = h.get m := by
        simp only [h',heap_get_set,beq_iff_eq,hmt,↓reduceIte]
      rw [same]
      have ready := hT.2 m old
      exact ready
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

/-- The destination's abstraction after the move: the written slot is the
source's abstraction, every other slot is framed by the destination's tree. -/
theorem array_move_update {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (h : Heap) (root : Val)
    (raw : Val) (model : JArrayRef α) (n : Nat) (t : Ty) (rs : JArray (Option Nat)) (xs : JArray α)
    (index source : Nat) (moved : α)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toTarget : reach h root n)
    (view : ArrayFacts doc h raw model n (.arr t) (.refs rs) xs)
    (sourceAbs : Abs.abs (α := α) doc h (.ref (some source)) = some moved)
    (hns : ¬ Reach h source n) :
    ArrayFacts doc (h.set n (.arr (.arr t) (.refs (rs.withElem index (some source))))) raw
      (some (xs.withElem index moved)) n (.arr t) (.refs (rs.withElem index (some source)))
      (xs.withElem index moved) := by
  let h' := h.set n (.arr (.arr t) (.refs (rs.withElem index (some source))))
  have kept : h'.get n = some (.arr (.arr t) (.refs (rs.withElem index (some source)))) :=
    heap_get_set_same h n _ _ view.stored
  refine ⟨view.raw,kept,view.carrier,by simp [Arr.typeOk],?_,rfl⟩
  have values : (Arr.refs (rs.withElem index (some source))).values =
      (Arr.refs rs).values.set index (.ref (some source)) := by
    simp only [Arr.values,JArray.withElem,List.map_set]
  rw [values]
  apply mapM_set_congr (Abs.abs (α := α) doc h) (Abs.abs (α := α) doc h')
    (Arr.refs rs).values xs.val index (.ref (some source)) moved view.pairwise
  · intro i v hv hi
    apply (law doc h h' v (heap_set_reach_frame h n _ v ?_)).1
    intro reached
    cases v <;> try contradiction
    case ref r =>
      cases r with
      | none => contradiction
      | some child =>
        have edge := array_value_edge h n (.arr t) (.refs rs) i child view.stored hv
        exact Tree.descendant_ne doc h root n child n (.elem i) typed layout tree toTarget edge reached
          (by simp only [MutableAt,view.stored]) rfl
  · rw [(law doc h h' (.ref (some source)) (heap_set_reach_frame h n _ _ hns)).1]
    exact sourceAbs

/-- The heap state after moving a source root into a slot of an array of the
destination root: the source occurrence leaves the forest; its tree avoided
the destination array; the read slots are framed. -/
theorem HeapState.move_elem {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (S T : LiveRoot) (state : HeapState doc id entry receiver h st (S :: T :: roots))
    (target source index : Nat) (t : Ty) (rs : JArray (Option Nat))
    (ho : h.get target = some (.arr (.arr t) (.refs rs)))
    (hv : S.value = .ref (some source)) (hsource : MutableAt doc h source)
    (htarget : reach h T.value target)
    (accepted : accepts doc h (.arr t) (.ref (some source)) = true)
    (hsb : S.building = false)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
        (h.set target (.arr (.arr t) (.refs (rs.withElem index (some source))))) st (T :: roots) ∧
      ¬ Reach h source target ∧
      HeapFrame h (h.set target (.arr (.arr t) (.refs (rs.withElem index (some source)))))
        (slotReach doc id h st) ∧
      Tree doc h T.value := by
  have mutable : MutableAt doc h target := by simp only [MutableAt,ho]
  have hT : T ∈ S :: T :: roots := by simp
  have hS : S ∈ S :: T :: roots := by simp
  have apart := (List.pairwise_cons.mp state.forest.apart).1 T (by simp)
  have hns : ¬ Reach h source target := by
    intro hr
    exact apart.1 target ⟨by rw [hv]; exact hr,mutable⟩ ⟨htarget,mutable⟩
  have hready := RootReady.move_elem (index := index) T S ho (state.forest.ready T hT)
    (state.forest.ready S hS) hv htarget hns hsb
  have htyped := refs_move_typed doc h target source t rs index state.typed ho accepted
  refine ⟨state.move_elem_subtree S T target source index (.arr t) rs ho hv hsource htarget
      htyped hready he,hns,?_,state.forest.trees T hT⟩
  apply heap_set_frame
  intro n hn heq
  subst n
  exact state.forest.slots T hT target ⟨htarget,mutable⟩ hn

/-- The element move as a one-edge subtree move. -/
theorem elem_subtree_move (h : Heap) (target source index : Nat) (elem : Ty) (rs : JArray (Option Nat))
    (ho : h.get target = some (.arr elem (.refs rs))) (hns : ¬ Reach h source target) :
    SubtreeMove h (h.set target (.arr elem (.refs (rs.withElem index (some source))))) target
      (.elem index) source :=
  ⟨elem_move_edges h target elem rs index source ho,
    heap_set_reach_frame h target _ (.ref (some source)) hns⟩

/-- A read origin after the move: what the value now reaches it reached
before, or the source reached, and both avoided the protected slots. -/
theorem ReadSafe.move_elem {doc : Doc} {id : String} {entry : Entry} {h : Heap}
    {target source : Nat} {elem : Ty} {rs : JArray (Option Nat)} {raw : Val} (index : Nat)
    (ho : h.get target = some (.arr elem (.refs rs))) (hns : ¬ Reach h source target)
    (safe : ReadSafe doc id entry h raw)
    (sourceSafe : ReadSafe doc id entry h (.ref (some source))) :
    ReadSafe doc id entry (h.set target (.arr elem (.refs (rs.withElem index (some source))))) raw := by
  refine ⟨fun m hm => ?_⟩
  rcases (elem_subtree_move h target source index elem rs ho hns).reachable raw m hm with old | ⟨_,fromSource⟩
  · exact safe.avoids m old
  · exact sourceSafe.avoids m fromSource

/-- A result origin after the move, by the same two footprints. -/
theorem ResultOrigin.move_elem {doc : Doc} {m : Method} {e : Entry} {h : Heap}
    {target source : Nat} {t : Ty} {rs : JArray (Option Nat)} {v : Val} (index : Nat)
    (ho : h.get target = some (.arr (.arr t) (.refs rs))) (hns : ¬ Reach h source target)
    (origin : ResultOrigin doc m e h v)
    (sourceOrigin : ResultOrigin doc m e h (.ref (some source))) :
    ResultOrigin doc m e (h.set target (.arr (.arr t) (.refs (rs.withElem index (some source))))) v := by
  intro n hn
  have mutable := set_mutable doc h target _ (.arr (.arr t) (.refs (rs.withElem index (some source))))
    ho ⟨rfl,fun ty => by cases ty <;> rfl,
      by simp only [Arr.values,List.length_map]; exact (List.length_set ..).symm⟩
  rcases (elem_subtree_move h target source index (.arr t) rs ho hns).footprint mutable v n hn with
    old | ⟨_,fromSource⟩
  · exact origin n old
  · exact sourceOrigin n fromSource

/-- An element of an array with a result origin has one: its footprint is
part of the array's. -/
theorem ResultOrigin.element {α : Type} [Abs α] {doc : Doc} {m : Method} {e : Entry} {h : Heap}
    {raw : Val} (origin : ResultOrigin doc m e h raw)
    (model : JArrayRef α) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (index : Nat) (value : Val) (view : ArrayFacts doc h raw model n elem a xs)
    (slot : a.values[index]? = some value) : ResultOrigin doc m e h value := by
  intro x footprint
  apply origin x
  refine ⟨?_,footprint.2⟩
  rw [view.raw]
  exact reach_array_value_sub h n elem a value view.stored (List.mem_of_getElem? slot) x footprint.1

/-- A path to the written array survives the write at that array: it never
needs an edge out of its last node. -/
theorem reach_set_target (h : Heap) (target : Nat) (obj : Obj) (a : Nat)
    (hr : Reach h a target) : Reach (h.set target obj) a target := by
  have claim : ∀ c, Reach h a c → Reach (h.set target obj) a c ∨ Reach (h.set target obj) a target := by
    intro c hc
    induction hc with
    | refl => exact Or.inl Reach.refl
    | @step b c _ slot edge ih =>
      rcases ih with prior | done
      · by_cases hb : b = target
        · subst b
          exact Or.inr prior
        · have same : (h.set target obj).get b = h.get b := by
            simp only [heap_get_set,beq_iff_eq,hb,↓reduceIte]
          exact Or.inl (Reach.step prior slot ((edge_of_get_eq h _ b c slot same).mpr edge))
      · exact Or.inr done
  rcases claim target hr with done | done <;> exact done

/-- The moved source's path from the destination root, in the post-heap. -/
theorem RootPath.moved_source {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {target source slot : Nat} {elem : Ty} {rs : JArray (Option Nat)}
    (ho : h.get target = some (.arr elem (.refs rs)))
    (occurrence : roots[index]? = some root) (htarget : reach h root.value target)
    (bound : slot < rs.val.length) :
    RootPath doc (h.set target (.arr elem (.refs (rs.withElem slot (some source))))) roots index root
      (.ref (some source)) := by
  refine ⟨occurrence,?_⟩
  intro m hm
  let h' := h.set target (.arr elem (.refs (rs.withElem slot (some source))))
  have edge : Edge h' target (.elem slot) source := by
    simp only [h',Edge,heap_get_set_same h target _ _ ho,JArray.withElem,List.getElem?_set_self bound]
  cases hroot : root.value with
  | ref r =>
    cases r with
    | none => rw [hroot] at htarget; exact False.elim htarget
    | some rootAddress =>
      rw [hroot] at htarget
      simp only [reach] at htarget ⊢
      have toTarget := reach_set_target h target (.arr elem (.refs (rs.withElem slot (some source))))
        rootAddress htarget
      exact reach_trans h' rootAddress source m (Reach.step toTarget _ edge) hm
  | _ => rw [hroot] at htarget; exact False.elim htarget

/-- A read-slot provenance across a frame of the read slots. -/
theorem slotBack_frame (doc : Doc) (id : String) (entry : Entry) (h h' : Heap) (st : Statics)
    (slots : ∀ n, slotReach doc id h st n → slotReach doc id entry.heap entry.statics n)
    (frame : HeapFrame h h' (slotReach doc id h st)) :
    ∀ n, slotReach doc id h' st n → slotReach doc id entry.heap entry.statics n := by
  intro n hn
  exact slots n ((slotReach_frame doc id h h' st frame n).mp hn)

end Sem.Tv
