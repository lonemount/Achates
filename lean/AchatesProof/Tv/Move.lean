import AchatesProof.Tv.Allocation
import AchatesProof.Tv.FieldStore

/-! Graph rules for moving a leaf reference into a field or array slot.
They are intentionally separate from scalar stores and from heap frames:
moving a tree changes reachability. Non-leaf moves require the corresponding
subtree rule; these lemmas do not claim that an arbitrary reference is a leaf. -/
namespace Sem.Tv
open Ir

def MutableAt (doc : Doc) (h : Heap) (n : Nat) : Prop :=
  match h.get n with
  | some (.arr _ _) => True
  | some (.obj cls _) => valueClass doc cls = false
  | none => False

theorem reach_step (h : Heap) (v : Val) (a b : Nat) (slot : Slot)
    (hr : reach h v a) (he : Edge h a slot b) : reach h v b := by
  cases v <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root => exact Reach.step hr slot he

/-- A store adds at most the selected edge, and may remove the old one.
The source leaf has no outgoing post-store edge, so a new path ends there. -/
structure LeafMove (h h' : Heap) (target : Nat) (slot : Slot) (source : Nat) : Prop where
  edges : ∀ a s b, Edge h' a s b → Edge h a s b ∨ a = target ∧ s = slot ∧ b = source
  leaf : ∀ s b, ¬ Edge h' source s b

theorem LeafMove.reachable {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : LeafMove h h' target slot source) (v : Val) (n : Nat)
    (hr : reach h' v n) : reach h v n ∨ n = source ∧ reach h v target := by
  cases v <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root =>
      induction hr with
      | refl => exact Or.inl Reach.refl
      | @step a b _ s edge ih =>
        rcases ih with old | ⟨rfl,_⟩
        · rcases move.edges a s b edge with prior | ⟨rfl,_,rfl⟩
          · exact Or.inl (Reach.step old s prior)
          · exact Or.inr ⟨rfl,old⟩
        · exact False.elim (move.leaf s b edge)

theorem LeafMove.parent {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : LeafMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (v : Val) (a b : Nat) (s : Slot) (ha : fp doc h' v a) (he : Edge h' a s b) :
    fp doc h v a := by
  have old : reach h v a := by
    rcases move.reachable v a ha.1 with old | ⟨rfl,_⟩
    · exact old
    · exact False.elim (move.leaf s b he)
  exact ⟨old,(hm a).mp ha.2⟩

theorem LeafMove.tree {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : LeafMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (v : Val) (ht : Tree doc h v) (hs : ¬ reach h v source) : Tree doc h' v := by
  constructor
  · intro a b x s t ha hb hx has hbt
    have ha' := move.parent hm v a x s ha has
    have hb' := move.parent hm v b x t hb hbt
    rcases move.edges a s x has with oldA | ⟨hat,hss,hxs⟩
    · rcases move.edges b t x hbt with oldB | ⟨_,_,hxs⟩
      · exact ht.1 a b x s t ha' hb'
          ⟨reach_step h v a x s ha'.1 oldA,(hm x).mp hx.2⟩ oldA oldB
      · exact False.elim (hs (hxs ▸ reach_step h v a x s ha'.1 oldA))
    · rcases move.edges b t x hbt with oldB | ⟨hbt,htt,_⟩
      · exact False.elim (hs (hxs ▸ reach_step h v b x t hb'.1 oldB))
      · exact ⟨hat.trans hbt.symm,hss.trans htt.symm⟩
  · intro a s root hv ha edge
    have ha' := move.parent hm v a root s ha edge
    rcases move.edges a s root edge with old | ⟨_,_,rfl⟩
    · exact ht.2 a s root hv ha' old
    · exact hs (by rw [hv]; exact Reach.refl)

/-- An untouched root cannot acquire the moved source, because it did not
reach the target. Mutable footprints and both building-identity clauses
therefore remain separated even if immutable objects were shared. -/
theorem LeafMove.apart {doc : Doc} {h h' : Heap} {target source : Nat} {slot : Slot}
    (move : LeafMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (a b : LiveRoot) (hab : RootsApart doc h a b)
    (ht : ¬ reach h b.value target) (hs : ¬ reach h b.value source) :
    RootsApart doc h' a b := by
  have hb : ∀ n, reach h' b.value n → reach h b.value n := by
    intro n hn
    rcases move.reachable b.value n hn with old | ⟨_,new⟩
    · exact old
    · exact False.elim (ht new)
  refine ⟨?_,?_,?_⟩
  · intro n ha hbn
    rcases move.reachable a.value n ha.1 with old | ⟨hnsource,_⟩
    · exact hab.1 n ⟨old,(hm n).mp ha.2⟩ ⟨hb n hbn.1,(hm n).mp hbn.2⟩
    · exact hs (hnsource ▸ hb n hbn.1)
  · intro building n hv hn
    exact hab.2.1 building n hv (hb n hn)
  · intro building n hv hn
    rcases move.reachable a.value n hn with old | ⟨hnsource,_⟩
    · exact hab.2.2 building n hv old
    · apply hs
      rw [hv,hnsource]
      exact Reach.refl

theorem field_move_edges (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (source : Nat)
    (ho : h.get target = some (.obj cls fields)) :
    ∀ a slot b, Edge (h.set target (.obj cls (replaceField fields key (.ref (some source))))) a slot b →
      Edge h a slot b ∨ a = target ∧ slot = .field key ∧ b = source := by
  intro a slot b he
  by_cases ha : a = target
  · subst a
    cases slot with
    | elem i => simp only [Edge,heap_get_set_same h target _ _ ho] at he
    | field k =>
      simp only [Edge,heap_get_set_same h target _ _ ho,lookup_replaceField] at he
      by_cases hk : k = key
      · subst k
        simp only [BEq.rfl,↓reduceIte] at he
        cases hl : lookup fields key with
        | none => simp only [hl,Option.map_none] at he; cases he
        | some v =>
          simp only [hl,Option.map_some,Option.some.injEq,Val.ref.injEq] at he
          have hb : source = b := he
          subst b
          exact Or.inr ⟨rfl,rfl,rfl⟩
      · exact Or.inl (by simpa only [Edge,ho,beq_iff_eq,hk,↓reduceIte] using he)
  · exact Or.inl (by simpa only [Edge,heap_get_set,beq_iff_eq,ha,↓reduceIte] using he)

theorem field_move_mutable (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (source : Nat)
    (ho : h.get target = some (.obj cls fields)) (n : Nat) :
    MutableAt doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) n ↔
      MutableAt doc h n := by
  by_cases hn : n = target
  · subst n
    simp only [MutableAt,heap_get_set_same h target _ _ ho,ho]
  · simp only [MutableAt,heap_get_set,beq_iff_eq,hn,↓reduceIte]

theorem field_leaf_move (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (source : Nat) (obj : Obj)
    (ho : h.get target = some (.obj cls fields)) (hs : h.get source = some obj)
    (hn : source ≠ target) (hl : LeafObject obj) :
    LeafMove h (h.set target (.obj cls (replaceField fields key (.ref (some source))))) target (.field key) source where
  edges := field_move_edges h target cls fields key source ho
  leaf s b := by
    apply leaf_no_edge _ source b obj s _ hl
    simpa only [heap_get_set,beq_iff_eq,hn,↓reduceIte] using hs

/-- Move a mutable leaf root into an owned object's field, removing its
independent root occurrence. Nullness of the resulting destination tree
and the protected entry scope are checked independently of graph shape. -/
theorem Forest.move_field_leaf {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (forest : Forest doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey) (obj : Obj)
    (ho : h.get target = some (.obj cls fields)) (hc : valueClass doc cls = false)
    (hs : h.get source = some obj) (hsource : sourceRoot.value = .ref (some source))
    (hmutable : MutableAt doc h source) (hleaf : LeafObject obj)
    (htarget : reach h targetRoot.value target)
    (hready : RootReady doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) targetRoot)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    Forest doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st (targetRoot :: roots) := by
  let h' := h.set target (.obj cls (replaceField fields key (.ref (some source))))
  have hpair := List.pairwise_cons.mp forest.apart
  have htail := List.pairwise_cons.mp hpair.2
  have hsourcefp : fp doc h sourceRoot.value source := ⟨by rw [hsource]; exact Reach.refl,hmutable⟩
  have htargetfp : fp doc h targetRoot.value target := ⟨htarget,by simp only [ho]; exact hc⟩
  have hnotSource : ¬ reach h targetRoot.value source := by
    intro hr
    exact (hpair.1 targetRoot (by simp)).1 source hsourcefp ⟨hr,hmutable⟩
  have hne : source ≠ target := by
    intro eq
    exact hnotSource (eq ▸ htarget)
  have move : LeafMove h h' target (.field key) source :=
    field_leaf_move h target cls fields key source obj ho hs hne hleaf
  have mutable : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n :=
    field_move_mutable doc h target cls fields key source ho
  have htq : ∀ q ∈ roots, ¬ reach h q.value target := by
    intro q hq hr
    exact (htail.1 q hq).1 target htargetfp ⟨hr,by simp only [ho]; exact hc⟩
  have hsq : ∀ q ∈ roots, ¬ reach h q.value source := by
    intro q hq hr
    exact (hpair.1 q (by simp only [List.mem_cons]; exact Or.inr hq)).1 source hsourcefp ⟨hr,hmutable⟩
  have frame : ∀ q ∈ roots, HeapFrame h h' (reach h q.value) := by
    intro q hq
    exact heap_set_reach_frame h target _ q.value (htq q hq)
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    apply heap_set_frame
    intro n hn heq
    subst n
    exact forest.slots targetRoot (by simp) target htargetfp hn
  have targetMem : targetRoot ∈ sourceRoot :: targetRoot :: roots := by simp
  have otherMem : ∀ q ∈ roots, q ∈ sourceRoot :: targetRoot :: roots := by
    intro q hq
    exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hq)
  refine {
    trees := ?_, apart := ?_, slots := ?_, ready := ?_, building := ?_,
    buildingSlots := ?_, reads := ?_, values := ?_ }
  · intro q hq
    rcases List.mem_cons.mp hq with heq | hq
    · subst q
      exact move.tree mutable targetRoot.value (forest.trees targetRoot targetMem) hnotSource
    · exact tree_of_frame doc h h' q.value (frame q hq) (forest.trees q (otherMem q hq))
  · exact .cons (fun q hq => move.apart mutable targetRoot q (htail.1 q hq) (htq q hq) (hsq q hq))
      (htail.2.imp_of_mem fun ha hb hab => rootsApart_frame doc h h' _ _ (frame _ ha) (frame _ hb) hab)
  · intro q hq n hfp hslot
    have oldSlot := (slotReach_frame doc id h h' st slots n).mp hslot
    rcases List.mem_cons.mp hq with heq | hq
    · subst q
      rcases move.reachable targetRoot.value n hfp.1 with old | ⟨hn,_⟩
      · exact forest.slots targetRoot targetMem n ⟨old,(mutable n).mp hfp.2⟩ oldSlot
      · subst n
        exact forest.slots sourceRoot (by simp) source hsourcefp oldSlot
    · exact forest.slots q (otherMem q hq) n
        ((fp_of_frame doc h h' q.value (frame q hq) n).mp hfp) oldSlot
  · intro q hq
    rcases List.mem_cons.mp hq with heq | hq
    · subst q
      exact hready
    · exact rootReady_frame doc h h' q (frame q hq) (forest.ready q (otherMem q hq))
  · intro q hq
    exact forest.building q (List.mem_cons_of_mem _ hq)
  · intro q hq hb n hv hn
    exact forest.buildingSlots q (List.mem_cons_of_mem _ hq) hb n hv
      ((slotReach_frame doc id h h' st slots n).mp hn)
  · exact heapFrame_trans entry.heap h h' _ forest.reads
      (heap_set_frame h target _ _ (fun n hn => he n hn.1 hn.2))
  · exact keepsValues_set_owned doc entry.heap h receiver target cls fields _ forest.values ho hc

theorem HeapState.move_field_leaf {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (state : HeapState doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey) (obj : Obj)
    (ho : h.get target = some (.obj cls fields)) (hc : valueClass doc cls = false)
    (hs : h.get source = some obj) (hsource : sourceRoot.value = .ref (some source))
    (hmutable : MutableAt doc h source) (hleaf : LeafObject obj)
    (htarget : reach h targetRoot.value target)
    (htyped : ObjectTyped doc (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
      (.obj cls (replaceField fields key (.ref (some source)))))
    (hready : RootReady doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) targetRoot)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st (targetRoot :: roots) := by
  let h' := h.set target (.obj cls (replaceField fields key (.ref (some source))))
  have typed : h'.typed doc := typed_set doc h target _ _ state.typed ho rfl htyped
  have domain : DomainExtends h h' := domainExtends_set h target _ _ ho rfl
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    apply heap_set_frame
    intro n hn heq
    subst n
    exact state.forest.slots targetRoot (by simp) target ⟨htarget,by simp only [ho]; exact hc⟩ hn
  refine ⟨state.forest.move_field_leaf sourceRoot targetRoot target source cls fields key obj
      ho hc hs hsource hmutable hleaf htarget hready he,typed,
    domainExtends_trans entry.heap h h' state.domain domain,?_,
    slotsLocated_frame doc id h h' st state.slotsLocated slots,state.entrySlotsLocated⟩
  intro r hr
  exact located_of_domain doc h h' r.value typed domain (state.rootsLocated r (List.mem_cons_of_mem _ hr))

end Sem.Tv
