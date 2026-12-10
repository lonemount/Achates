import AchatesProof.Tv.Move

/-! Reference moves add one incoming edge to an existing subtree. Shared
immutable descendants are permitted: separation is used only at mutable
identities, with the building-root clauses checked at their actual identities. -/
namespace Sem.Tv
open Ir

structure SubtreeMove (h h' : Heap) (target : Nat) (slot : Slot) (source : Nat) : Prop where
  edges : ∀ a s b, Edge h' a s b → Edge h a s b ∨ a = target ∧ s = slot ∧ b = source
  sourceFrame : HeapFrame h h' (Reach h source)

theorem SubtreeMove.reachable {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : SubtreeMove h h' target slot source) (v : Val) (n : Nat)
    (hr : reach h' v n) : reach h v n ∨ reach h v target ∧ Reach h source n := by
  cases v <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root =>
      induction hr with
      | refl => exact Or.inl Reach.refl
      | @step a b _ s edge ih =>
        rcases ih with old | ⟨toTarget,fromSource⟩
        · rcases move.edges a s b edge with prior | ⟨rfl,_,rfl⟩
          · exact Or.inl (Reach.step old s prior)
          · exact Or.inr ⟨old,Reach.refl⟩
        · exact Or.inr ⟨toTarget,Reach.step fromSource s
            ((edge_of_get_eq h h' a b s (move.sourceFrame a fromSource)).mp edge)⟩

theorem SubtreeMove.footprint {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (v : Val) (n : Nat) (hf : fp doc h' v n) :
    fp doc h v n ∨ reach h v target ∧ fp doc h (.ref (some source)) n := by
  rcases move.reachable v n hf.1 with old | ⟨ht,hs⟩
  · exact Or.inl ⟨old,(hm n).mp hf.2⟩
  · exact Or.inr ⟨ht,hs,(hm n).mp hf.2⟩

/-- A destination tree and a separated source tree become one tree. The
old edge at the destination slot may disappear; no frame for it is assumed. -/
theorem SubtreeMove.tree {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (v : Val) (hd : Tree doc h v) (hs : Tree doc h (.ref (some source)))
    (apart : ∀ n, fp doc h v n → ¬ fp doc h (.ref (some source)) n)
    (notSource : ¬ reach h v source) (notTarget : ¬ Reach h source target)
    (toTarget : reach h v target) : Tree doc h' v := by
  have oldChild : ∀ v a x s, fp doc h v a → Edge h a s x → MutableAt doc h x → fp doc h v x :=
    fun v a x s ha he hx => ⟨reach_step h v a x s ha.1 he,hx⟩
  have oldUnique : ∀ a b x s t, fp doc h' v a → fp doc h' v b → fp doc h' v x →
      Edge h a s x → Edge h b t x → a = b ∧ s = t := by
    intro a b x s t ha hb hx ea eb
    have mx := (hm x).mp hx.2
    rcases move.footprint hm v a ha with da | ⟨_,sa⟩ <;>
      rcases move.footprint hm v b hb with db | ⟨_,sb⟩
    · exact hd.1 a b x s t da db (oldChild v a x s da ea mx) ea eb
    · exact False.elim (apart x (oldChild v a x s da ea mx)
        (oldChild (.ref (some source)) b x t sb eb mx))
    · exact False.elim (apart x (oldChild v b x t db eb mx)
        (oldChild (.ref (some source)) a x s sa ea mx))
    · exact hs.1 a b x s t sa sb (oldChild (.ref (some source)) a x s sa ea mx) ea eb
  have noOldSource : ∀ a s, fp doc h' v a → ¬ Edge h a s source := by
    intro a s ha edge
    rcases move.footprint hm v a ha with da | ⟨_,sa⟩
    · exact notSource (reach_step h v a source s da.1 edge)
    · exact hs.2 a s source rfl sa edge
  constructor
  · intro a b x s t ha hb hx ea eb
    rcases move.edges a s x ea with oldA | ⟨haeq,hseq,hxeq⟩
    · rcases move.edges b t x eb with oldB | ⟨_,_,hxeq⟩
      · exact oldUnique a b x s t ha hb hx oldA oldB
      · subst x; exact False.elim (noOldSource a s ha oldA)
    · subst a; subst s; subst x
      rcases move.edges b t source eb with oldB | ⟨hbeq,hteq,_⟩
      · exact False.elim (noOldSource b t hb oldB)
      · exact ⟨hbeq.symm,hteq.symm⟩
  · intro a s root hv ha edge
    rcases move.edges a s root edge with old | ⟨_,_,he⟩
    · rcases move.footprint hm v a ha with da | ⟨_,sa⟩
      · exact hd.2 a s root hv da old
      · have toRoot := reach_step h (.ref (some source)) a root s sa.1 old
        have rootTarget : Reach h root target := by simpa only [hv,reach] using toTarget
        exact notTarget (reach_trans h source root target toRoot rootTarget)
    · exact notSource (by rw [hv,he]; exact Reach.refl)

theorem SubtreeMove.apart {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (sourceRoot a b : LiveRoot) (hv : sourceRoot.value = .ref (some source))
    (hab : RootsApart doc h a b) (hsb : RootsApart doc h sourceRoot b)
    (ht : ¬ reach h b.value target) : RootsApart doc h' a b := by
  have oldB : ∀ n, reach h' b.value n → reach h b.value n := by
    intro n hn
    rcases move.reachable b.value n hn with old | ⟨new,_⟩
    · exact old
    · exact False.elim (ht new)
  refine ⟨?_,?_,?_⟩
  · intro n ha hb
    have hb' : fp doc h b.value n := ⟨oldB n hb.1,(hm n).mp hb.2⟩
    rcases move.footprint hm a.value n ha with old | ⟨_,new⟩
    · exact hab.1 n old hb'
    · exact hsb.1 n (by simpa only [hv,reach] using new) hb'
  · intro building n hn hb
    exact hab.2.1 building n hn (oldB n hb)
  · intro building n hn ha
    rcases move.reachable a.value n ha with old | ⟨_,new⟩
    · exact hab.2.2 building n hn old
    · exact hsb.2.2 building n hn (by simpa only [hv,reach] using new)

/-- Attach a mutable source root to a mutable destination node, dropping the
source occurrence. Readiness and preservation scopes are local obligations
of the concrete store; they are not postulated by the method theorem. -/
theorem Forest.move_subtree {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (forest : Forest doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (slot : Slot)
    (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (away : HeapFrame h h' (fun n => n ≠ target))
    (hv : sourceRoot.value = .ref (some source))
    (hsource : MutableAt doc h source) (htarget : fp doc h targetRoot.value target)
    (hready : RootReady doc h' targetRoot)
    (he : HeapFrame h h' (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n))
    (hvalues : KeepsValues doc entry.heap receiver h') :
    Forest doc id entry receiver h' st (targetRoot :: roots) := by
  have pair := List.pairwise_cons.mp forest.apart
  have tail := List.pairwise_cons.mp pair.2
  have srcfp : fp doc h sourceRoot.value source := ⟨by rw [hv,reach]; exact Reach.refl,hsource⟩
  have notSource : ¬ reach h targetRoot.value source := fun hr =>
    (pair.1 targetRoot (by simp)).1 source srcfp ⟨hr,hsource⟩
  have notTarget : ¬ Reach h source target := fun hr =>
    (pair.1 targetRoot (by simp)).1 target ⟨by simpa only [hv,reach] using hr,htarget.2⟩ htarget
  have frame : ∀ q ∈ roots, HeapFrame h h' (reach h q.value) := by
    intro q hq n hn
    apply away n
    intro eq
    subst n
    exact (tail.1 q hq).1 target htarget ⟨hn,htarget.2⟩
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    intro n hn
    apply away n
    intro eq
    subst n
    exact forest.slots targetRoot (by simp) target htarget hn
  have tm : targetRoot ∈ sourceRoot :: targetRoot :: roots := by simp
  have other : ∀ q ∈ roots, q ∈ sourceRoot :: targetRoot :: roots := by
    intro q hq
    exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq)
  refine ⟨?_,?_,?_,?_,?_,?_,heapFrame_trans entry.heap h h' _ forest.reads he,hvalues⟩
  · intro q hq
    rcases List.mem_cons.mp hq with eq | hq
    · subst q
      apply move.tree hm targetRoot.value (forest.trees targetRoot tm)
        (by simpa only [hv,reach] using forest.trees sourceRoot (by simp))
        _ notSource notTarget htarget.1
      intro n hd hs
      exact (pair.1 targetRoot (by simp)).1 n (by simpa only [hv,reach] using hs) hd
    · exact tree_of_frame doc h h' q.value (frame q hq) (forest.trees q (other q hq))
  · exact .cons (fun q hq => move.apart hm sourceRoot targetRoot q hv (tail.1 q hq)
        (pair.1 q (by simp only [List.mem_cons]; exact Or.inr hq))
        (fun hr => (tail.1 q hq).1 target htarget ⟨hr,htarget.2⟩))
      (tail.2.imp_of_mem fun ha hb hab => rootsApart_frame doc h h' _ _ (frame _ ha) (frame _ hb) hab)
  · intro q hq n hfp hslot
    have oldSlot := (slotReach_frame doc id h h' st slots n).mp hslot
    rcases List.mem_cons.mp hq with eq | hq
    · subst q
      rcases move.footprint hm targetRoot.value n hfp with old | ⟨_,new⟩
      · exact forest.slots targetRoot tm n old oldSlot
      · exact forest.slots sourceRoot (by simp) n (by simpa only [hv,reach] using new) oldSlot
    · exact forest.slots q (other q hq) n
        ((fp_of_frame doc h h' q.value (frame q hq) n).mp hfp) oldSlot
  · intro q hq
    rcases List.mem_cons.mp hq with eq | hq
    · subst q; exact hready
    · exact rootReady_frame doc h h' q (frame q hq) (forest.ready q (other q hq))
  · intro q hq
    exact forest.building q (List.mem_cons_of_mem _ hq)
  · intro q hq hb n hn hr
    exact forest.buildingSlots q (List.mem_cons_of_mem _ hq) hb n hn
      ((slotReach_frame doc id h h' st slots n).mp hr)

theorem sameTag_mutable (doc : Doc) (h h' : Heap) (n : Nat) (before after : Obj)
    (hb : h.get n = some before) (ha : h'.get n = some after) (hs : SameTag before after) :
    MutableAt doc h' n ↔ MutableAt doc h n := by
  cases before <;> cases after <;> simp_all [SameTag,MutableAt]

theorem set_mutable (doc : Doc) (h : Heap) (target : Nat) (before after : Obj)
    (ho : h.get target = some before) (hs : SameTag before after) (n : Nat) :
    MutableAt doc (h.set target after) n ↔ MutableAt doc h n := by
  by_cases hn : n = target
  · subst n
    exact sameTag_mutable doc h (h.set target after) target before after ho
      (heap_get_set_same h target before after ho) hs
  · simp only [MutableAt,heap_get_set,beq_iff_eq,hn,↓reduceIte]

theorem keepsValues_set_mutable (doc : Doc) (entry h : Heap) (receiver : Option Nat)
    (target : Nat) (before after : Obj) (hv : KeepsValues doc entry receiver h)
    (ho : h.get target = some before) (hm : MutableAt doc h target) :
    KeepsValues doc entry receiver (h.set target after) := by
  cases before with
  | arr elem a => exact keepsValues_set_array doc entry h receiver target elem a after hv ho
  | obj cls fs =>
    exact keepsValues_set_owned doc entry h receiver target cls fs after hv ho
      (by simpa only [MutableAt,ho] using hm)

/-- Common heap-state rule for a reference store. The concrete node supplies
its one-edge description, tag equality and post-object typing. -/
theorem HeapState.move_set_subtree {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (state : HeapState doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (slot : Slot) (before after : Obj)
    (ho : h.get target = some before) (htags : SameTag before after)
    (edges : ∀ a s b, Edge (h.set target after) a s b →
      Edge h a s b ∨ a = target ∧ s = slot ∧ b = source)
    (hv : sourceRoot.value = .ref (some source)) (hsource : MutableAt doc h source)
    (htarget : fp doc h targetRoot.value target)
    (htyped : ObjectTyped doc (h.set target after) after)
    (hready : RootReady doc (h.set target after) targetRoot)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver (h.set target after) st (targetRoot :: roots) := by
  let h' := h.set target after
  have domain := domainExtends_set h target before after ho htags
  have typed := typed_set doc h target before after state.typed ho htags htyped
  have notTarget : ¬ reach h sourceRoot.value target := by
    intro hr
    exact ((List.pairwise_cons.mp state.forest.apart).1 targetRoot (by simp)).1 target
      ⟨hr,htarget.2⟩ htarget
  have move : SubtreeMove h h' target slot source := ⟨edges,
    heap_set_reach_frame h target after (.ref (some source)) (by simpa only [hv] using notTarget)⟩
  have away : HeapFrame h h' (fun n => n ≠ target) := heap_set_frame h target after _ (fun _ hn => hn)
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    apply heap_set_frame
    intro n hn eq
    subst n
    exact state.forest.slots targetRoot (by simp) target htarget hn
  refine ⟨state.forest.move_subtree sourceRoot targetRoot target source slot move
      (set_mutable doc h target before after ho htags) away hv hsource htarget hready
      (heap_set_frame h target after _ (fun n hn => he n hn.1 hn.2))
      (keepsValues_set_mutable doc entry.heap h receiver target before after state.forest.values ho htarget.2),
    typed,domainExtends_trans entry.heap h h' state.domain domain,?_,
    slotsLocated_frame doc id h h' st state.slotsLocated slots,state.entrySlotsLocated⟩
  intro r hr
  exact located_of_domain doc h h' r.value typed domain (state.rootsLocated r (List.mem_cons_of_mem _ hr))

theorem HeapState.move_field_subtree {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (state : HeapState doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (ho : h.get target = some (.obj cls fields)) (hc : valueClass doc cls = false)
    (hv : sourceRoot.value = .ref (some source)) (hsource : MutableAt doc h source)
    (htarget : reach h targetRoot.value target)
    (htyped : ObjectTyped doc (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
      (.obj cls (replaceField fields key (.ref (some source)))))
    (hready : RootReady doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) targetRoot)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st (targetRoot :: roots) :=
  state.move_set_subtree sourceRoot targetRoot target source (.field key) _ _ ho rfl
    (field_move_edges h target cls fields key source ho) hv hsource ⟨htarget,by simp only [ho]; exact hc⟩
    htyped hready he

theorem elem_move_edges (h : Heap) (target : Nat) (elem : Ty) (xs : JArray (Option Nat))
    (index source : Nat) (ho : h.get target = some (.arr elem (.refs xs))) :
    ∀ a slot b, Edge (h.set target (.arr elem (.refs (xs.withElem index (some source))))) a slot b →
      Edge h a slot b ∨ a = target ∧ slot = .elem index ∧ b = source := by
  intro a slot b he
  by_cases ha : a = target
  · subst a
    cases slot with
    | field key => simp only [Edge,heap_get_set_same h target _ _ ho] at he
    | elem i =>
      simp only [Edge,heap_get_set_same h target _ _ ho,JArray.withElem,List.getElem?_set] at he
      by_cases hi : index = i
      · subst i
        simp only [↓reduceIte] at he
        split at he
        · have hb : source = b := Option.some.inj (Option.some.inj he)
          subst b
          exact Or.inr ⟨rfl,rfl,rfl⟩
        · cases he
      · exact Or.inl (by simpa only [Edge,ho,hi,↓reduceIte] using he)
  · exact Or.inl (by simpa only [Edge,heap_get_set,beq_iff_eq,ha,↓reduceIte] using he)

theorem HeapState.move_elem_subtree {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (state : HeapState doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source index : Nat) (elem : Ty) (xs : JArray (Option Nat))
    (ho : h.get target = some (.arr elem (.refs xs)))
    (hv : sourceRoot.value = .ref (some source)) (hsource : MutableAt doc h source)
    (htarget : reach h targetRoot.value target)
    (htyped : ObjectTyped doc (h.set target (.arr elem (.refs (xs.withElem index (some source)))))
      (.arr elem (.refs (xs.withElem index (some source)))))
    (hready : RootReady doc (h.set target (.arr elem (.refs (xs.withElem index (some source))))) targetRoot)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
      (h.set target (.arr elem (.refs (xs.withElem index (some source))))) st (targetRoot :: roots) :=
  state.move_set_subtree sourceRoot targetRoot target source (.elem index) _ _ ho
    ⟨rfl,by intro ty; cases ty <;> rfl,
      by simp only [Arr.values,List.length_map]; exact (List.length_set ..).symm⟩ (elem_move_edges h target elem xs index source ho) hv hsource
    ⟨htarget,by simp only [ho]⟩ htyped hready he

end Sem.Tv
