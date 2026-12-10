import AchatesProof.Tv.Value

/-! Copying an immutable subtree into a field preserves the source root.
For an immutable destination the write must be through its isolated building
root; preservation of entry value objects still checks the actual receiver. -/
namespace Sem.Tv
open Ir

theorem SubtreeMove.immutable_footprint {doc : Doc} {h h' : Heap}
    {target source : Nat} {slot : Slot} (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (hi : ImmutableReach doc h (.ref (some source))) (v : Val) (n : Nat)
    (hf : fp doc h' v n) : fp doc h v n := by
  rcases move.footprint hm v n hf with old | ⟨_,new⟩
  · exact old
  · exact False.elim (hi.no_fp n new)

theorem SubtreeMove.immutable_tree {doc : Doc} {h h' : Heap}
    {target source : Nat} {slot : Slot} (move : SubtreeMove h h' target slot source)
    (hm : ∀ n, MutableAt doc h' n ↔ MutableAt doc h n)
    (hi : ImmutableReach doc h (.ref (some source))) (v : Val) (ht : Tree doc h v) :
    Tree doc h' v := by
  have old := move.immutable_footprint hm hi
  have edge : ∀ a x s, fp doc h' v x → Edge h' a s x → Edge h a s x := by
    intro a x s hx he
    rcases move.edges a s x he with prior | ⟨_,_,eq⟩
    · exact prior
    · exact False.elim (hi.no_fp source ⟨Reach.refl,(hm source).mp (eq ▸ hx.2)⟩)
  refine ⟨fun a b x s t ha hb hx ea eb =>
    ht.1 a b x s t (old v a ha) (old v b hb) (old v x hx)
      (edge a x s hx ea) (edge b x t hx eb),?_⟩
  intro a s root hv ha he
  rcases move.edges a s root he with prior | ⟨_,_,rfl⟩
  · exact ht.2 a s root hv (old v a ha) prior
  · exact hi.no_fp a (by simpa only [hv] using old v a ha)

theorem field_reference_ready (doc : Doc) (h : Heap) (target source : Nat)
    (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (sourceRoot targetRoot : LiveRoot)
    (ho : h.get target = some (.obj cls fields))
    (move : SubtreeMove h (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
      target (.field key) source)
    (hv : sourceRoot.value = .ref (some source)) (hb : sourceRoot.building = false)
    (hs : RootReady doc h sourceRoot) (ht : RootReady doc h targetRoot) :
    RootReady doc (h.set target (.obj cls (replaceField fields key (.ref (some source))))) targetRoot := by
  refine ⟨ht.1,?_⟩
  intro n hn
  by_cases heq : n = target
  · subst n
    rw [heap_get_set_same h target _ _ ho]
    intro decls k f hd hf href hnull hbuild
    rw [lookup_replaceField]
    by_cases hk : k = key
    · subst k
      simp only [BEq.rfl,↓reduceIte]
      cases lookup fields key <;> simp
    · simp only [beq_iff_eq,hk,↓reduceIte]
      rcases move.reachable targetRoot.value target hn with old | ⟨old,_⟩
      all_goals
        have ready := ht.2 target old
        simp only [ho] at ready
        exact ready decls k f hd hf href hnull hbuild
  · have get : (h.set target (.obj cls (replaceField fields key (.ref (some source))))).get n = h.get n := by
      simp only [heap_get_set,beq_iff_eq,heq,↓reduceIte]
    rw [get]
    rcases move.reachable targetRoot.value n hn with old | ⟨_,new⟩
    · exact ht.2 n old
    · have ready := hs.2 n (by simpa only [hv,reach] using new)
      cases hn : h.get n with
      | none => trivial
      | some obj =>
        cases obj with
        | arr elem a =>
          cases a <;> try trivial
          simpa only [hn] using ready
        | obj actual fs =>
          simp only [hn] at ready
          intro decls k f hd hf href hnull _
          exact ready decls k f hd hf href hnull (Or.inl hb)

/-- The field is writable either at a mutable node or at this root's own
building identity. Full isolation is used for the latter, not its footprint. -/
theorem Forest.copy_field_value {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (forest : Forest doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (ho : h.get target = some (.obj cls fields))
    (hv : sourceRoot.value = .ref (some source)) (hb : sourceRoot.building = false)
    (hi : ImmutableReach doc h sourceRoot.value)
    (ht : reach h targetRoot.value target)
    (access : MutableAt doc h target ∨ targetRoot.building = true ∧ targetRoot.value = .ref (some target))
    (allowed : valueClass doc cls = false ∨ receiver = some target)
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    Forest doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st
      (sourceRoot :: targetRoot :: roots) := by
  let h' := h.set target (.obj cls (replaceField fields key (.ref (some source))))
  have pair := List.pairwise_cons.mp forest.apart
  have tail := List.pairwise_cons.mp pair.2
  have noSource : ¬ reach h sourceRoot.value target := by
    rcases access with mutable | ⟨building,root⟩
    · exact fun hr => hi.no_fp target ⟨hr,mutable⟩
    · exact (pair.1 targetRoot (by simp)).2.2 building target root
  have noOther : ∀ q ∈ roots, ¬ reach h q.value target := by
    intro q hq
    rcases access with mutable | ⟨building,root⟩
    · exact fun hr => (tail.1 q hq).1 target ⟨ht,mutable⟩ ⟨hr,mutable⟩
    · exact (tail.1 q hq).2.1 building target root
  have frameSource : HeapFrame h h' (reach h sourceRoot.value) :=
    heap_set_reach_frame h target _ sourceRoot.value noSource
  have move : SubtreeMove h h' target (.field key) source :=
    ⟨field_move_edges h target cls fields key source ho,by simpa only [HeapFrame,hv,reach] using frameSource⟩
  have mutable := field_move_mutable doc h target cls fields key source ho
  have immutable : ImmutableReach doc h (.ref (some source)) := by simpa only [hv] using hi
  have noBuilding : ∀ q ∈ sourceRoot :: targetRoot :: roots, q.building = true →
      ∀ n, q.value = .ref (some n) → ¬ reach h sourceRoot.value n := by
    intro q hq hbuild n hn
    rcases List.mem_cons.mp hq with eq | hq
    · subst q; simp only [hb,Bool.false_eq_true] at hbuild
    · exact (pair.1 q hq).2.2 hbuild n hn
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    apply heap_set_frame
    intro n hn eq
    subst n
    rcases access with hm | ⟨hbuild,root⟩
    · exact forest.slots targetRoot (by simp) target ⟨ht,hm⟩ hn
    · exact forest.buildingSlots targetRoot (by simp) hbuild target root hn
  refine ⟨?_,?_,?_,?_,forest.building,?_,?_,?_⟩
  · intro q hq
    exact move.immutable_tree mutable immutable q.value (forest.trees q hq)
  · exact forest.apart.imp_of_mem fun ha hb hab => by
      refine ⟨fun n hna hnb => hab.1 n
        (move.immutable_footprint mutable immutable _ n hna)
        (move.immutable_footprint mutable immutable _ n hnb),?_,?_⟩
      · intro build n hn hr
        rcases move.reachable _ n hr with old | ⟨_,new⟩
        · exact hab.2.1 build n hn old
        · exact noBuilding _ ha build n hn (by simpa only [hv,reach] using new)
      · intro build n hn hr
        rcases move.reachable _ n hr with old | ⟨_,new⟩
        · exact hab.2.2 build n hn old
        · exact noBuilding _ hb build n hn (by simpa only [hv,reach] using new)
  · intro q hq n hfp hslot
    exact forest.slots q hq n (move.immutable_footprint mutable immutable _ n hfp)
      ((slotReach_frame doc id h h' st slots n).mp hslot)
  · intro q hq
    rcases List.mem_cons.mp hq with eq | hq
    · subst q; exact rootReady_frame doc h h' sourceRoot frameSource (forest.ready _ (by simp))
    · rcases List.mem_cons.mp hq with eq | hq
      · subst q
        exact field_reference_ready doc h target source cls fields key sourceRoot targetRoot ho move
          hv hb (forest.ready _ (by simp)) (forest.ready _ (by simp))
      · exact rootReady_frame doc h h' q (heap_set_reach_frame h target _ q.value (noOther q hq))
          (forest.ready q (by simp only [List.mem_cons]; exact Or.inr (Or.inr hq)))
  · intro q hq build n hn hslot
    exact forest.buildingSlots q hq build n hn ((slotReach_frame doc id h h' st slots n).mp hslot)
  · exact heapFrame_trans entry.heap h h' _ forest.reads
      (heap_set_frame h target _ _ (fun n hn => he n hn.1 hn.2))
  · rcases allowed with hc | hc
    · exact keepsValues_set_owned doc entry.heap h receiver target cls fields _ forest.values ho hc
    · subst receiver
      exact keepsValues_set_receiver doc entry.heap h target _ forest.values

theorem HeapState.copy_field_value {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (sourceRoot targetRoot : LiveRoot)
    (state : HeapState doc id entry receiver h st (sourceRoot :: targetRoot :: roots))
    (target source : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (ho : h.get target = some (.obj cls fields))
    (hv : sourceRoot.value = .ref (some source)) (hb : sourceRoot.building = false)
    (hi : ImmutableReach doc h sourceRoot.value) (ht : reach h targetRoot.value target)
    (access : MutableAt doc h target ∨ targetRoot.building = true ∧ targetRoot.value = .ref (some target))
    (allowed : valueClass doc cls = false ∨ receiver = some target)
    (typed : ObjectTyped doc (h.set target (.obj cls (replaceField fields key (.ref (some source)))))
      (.obj cls (replaceField fields key (.ref (some source)))))
    (he : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref (some source))))) st
      (sourceRoot :: targetRoot :: roots) := by
  let after := Obj.obj cls (replaceField fields key (.ref (some source)))
  have domain := domainExtends_set h target _ after ho rfl
  have typed := typed_set doc h target _ after state.typed ho rfl typed
  have slots : HeapFrame h (h.set target after) (slotReach doc id h st) := by
    apply heap_set_frame
    intro n hn eq
    subst n
    rcases access with hm | ⟨hbuild,root⟩
    · exact state.forest.slots targetRoot (by simp) target ⟨ht,hm⟩ hn
    · exact state.forest.buildingSlots targetRoot (by simp) hbuild target root hn
  exact ⟨state.forest.copy_field_value sourceRoot targetRoot target source cls fields key ho hv hb hi ht
      access allowed he,typed,domainExtends_trans entry.heap h _ state.domain domain,
    fun r hr => located_of_domain doc h _ r.value typed domain (state.rootsLocated r hr),
    slotsLocated_frame doc id h _ st state.slotsLocated slots,state.entrySlotsLocated⟩

end Sem.Tv
