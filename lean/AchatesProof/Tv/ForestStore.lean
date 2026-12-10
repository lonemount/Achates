import AchatesProof.Tv.Forest

/-! Primitive-array stores change element values without moving references.
Prove their forest preservation from the actual heap replacement. Stores of
reference elements require the separate move rule; they cannot use this rule. -/
namespace Sem.Tv
open Ir

def ScalarArray : Arr → Prop
  | .refs _ => False
  | _ => True

/-- A common reference graph transports reach even when stored scalar values
change. This is weaker than an object frame and cannot transport abstraction. -/
theorem reach_of_edges (h h' : Heap)
    (he : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) (root n : Nat) :
    Reach h' root n ↔ Reach h root n := by
  constructor
  · intro hn
    induction hn with
    | refl => exact .refl
    | step prior slot edge ih => exact .step ih slot ((he _ _ _).mp edge)
  · intro hn
    induction hn with
    | refl => exact .refl
    | step prior slot edge ih => exact .step ih slot ((he _ _ _).mpr edge)

theorem val_reach_of_edges (h h' : Heap)
    (he : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) (v : Val) (n : Nat) :
    reach h' v n ↔ reach h v n := by
  cases v <;> try rfl
  case ref r => cases r with
    | none => rfl
    | some root => exact reach_of_edges h h' he root n

theorem scalarArray_edges (h : Heap) (target : Nat) (elem : Ty) (a a' : Arr)
    (ho : h.get target = some (.arr elem a)) (ha : ScalarArray a) (hb : ScalarArray a') :
    ∀ n slot child, Edge (h.set target (.arr elem a')) n slot child ↔ Edge h n slot child := by
  intro n slot child
  by_cases hn : n = target
  · subst n
    simp only [Edge, heap_get_set_same h target _ _ ho, ho]
    cases a <;> cases a' <;> cases slot <;> simp_all only [ScalarArray]
  · simp only [Edge, heap_get_set, beq_iff_eq, hn, ↓reduceIte]

theorem scalarArray_fp (doc : Doc) (h : Heap) (target : Nat) (elem : Ty) (a a' : Arr)
    (ho : h.get target = some (.arr elem a)) (ha : ScalarArray a) (hb : ScalarArray a')
    (v : Val) (n : Nat) : fp doc (h.set target (.arr elem a')) v n ↔ fp doc h v n := by
  have hr := val_reach_of_edges h (h.set target (.arr elem a'))
    (scalarArray_edges h target elem a a' ho ha hb) v n
  unfold fp
  rw [hr]
  by_cases hn : n = target
  · subst n
    rw [heap_get_set_same h target _ _ ho,ho]
  · rw [heap_get_set]
    simp only [beq_iff_eq, hn, ↓reduceIte]

theorem tree_of_edges_fp (doc : Doc) (h h' : Heap) (v : Val)
    (he : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b)
    (hf : ∀ n, fp doc h' v n ↔ fp doc h v n) (ht : Tree doc h v) : Tree doc h' v := by
  constructor
  · intro a b x s t ha hb hx has hbt
    exact ht.1 a b x s t ((hf a).mp ha) ((hf b).mp hb) ((hf x).mp hx)
      ((he a s x).mp has) ((he b t x).mp hbt)
  · intro a s root hv ha hedge
    exact ht.2 a s root hv ((hf a).mp ha) ((he a s root).mp hedge)

theorem slotReach_of_edges (doc : Doc) (id : String) (h h' : Heap) (st : Statics)
    (he : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) (n : Nat) :
    slotReach doc id h' st n ↔ slotReach doc id h st n := by
  constructor
  · rintro ⟨k,hk,v,hv,hn⟩
    exact ⟨k,hk,v,hv,(val_reach_of_edges h h' he v n).mp hn⟩
  · rintro ⟨k,hk,v,hv,hn⟩
    exact ⟨k,hk,v,hv,(val_reach_of_edges h h' he v n).mpr hn⟩

theorem scalarArray_ready (doc : Doc) (h : Heap) (target : Nat) (elem : Ty) (a a' : Arr)
    (ho : h.get target = some (.arr elem a)) (ha : ScalarArray a) (hb : ScalarArray a')
    (r : LiveRoot) (hr : RootReady doc h r) : RootReady doc (h.set target (.arr elem a')) r := by
  refine ⟨hr.1, ?_⟩
  intro n hn
  have old := (val_reach_of_edges h (h.set target (.arr elem a'))
    (scalarArray_edges h target elem a a' ho ha hb) r.value n).mp hn
  by_cases hnt : n = target
  · subst n
    rw [heap_get_set_same h target _ _ ho]
    cases a' <;> simp_all only [ScalarArray]
  · have hg : (h.set target (.arr elem a')).get n = h.get n := by
      simp only [heap_get_set, beq_iff_eq, hnt, ↓reduceIte]
    simpa only [hg] using hr.2 n old

/-- A write through an entry argument cannot name an identity in the
protected read-slot scope, which by definition excludes every argument. -/
theorem readScope_not_argument (doc : Doc) (id : String) (entry : Entry)
    (arg : Val) (target : Nat) (ha : arg ∈ entry.args) (hr : reach entry.heap arg target) :
    ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target := by
  intro n _ hn he
  subst n
  exact hn arg ha hr

/-- Transport a forest across a scalar update from its separately checked
graph, footprint, nullness and preservation facts. A common graph alone does
not license a frame or a change from a non-null field to a null one. -/
theorem Forest.sameGraph {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (he : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b)
    (hf : ∀ v n, fp doc h' v n ↔ fp doc h v n)
    (hn : ∀ r ∈ roots, RootReady doc h' r)
    (hr : HeapFrame h h' (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n))
    (hv : KeepsValues doc entry.heap receiver h') :
    Forest doc id entry receiver h' st roots where
  trees r hm := tree_of_edges_fp doc h h' r.value he (hf r.value) (forest.trees r hm)
  apart := forest.apart.imp fun {r q} hsep =>
    ⟨fun n hn hq => hsep.1 n ((hf r.value n).mp hn) ((hf q.value n).mp hq),
      fun hb n hv hn => hsep.2.1 hb n hv ((val_reach_of_edges h h' he q.value n).mp hn),
      fun hb n hv hn => hsep.2.2 hb n hv ((val_reach_of_edges h h' he r.value n).mp hn)⟩
  slots r hm n hn hs := forest.slots r hm n ((hf r.value n).mp hn)
    ((slotReach_of_edges doc id h h' st he n).mp hs)
  ready := hn
  building := forest.building
  buildingSlots r hm hb n hv hs := forest.buildingSlots r hm hb n hv
    ((slotReach_of_edges doc id h h' st he n).mp hs)
  reads := heapFrame_trans entry.heap h h' _ forest.reads hr
  values := hv

/-- The entry read-slot scope must exclude the store target. The walk proves
this from the target root's origin (entry parameter or fresh allocation),
not from mutable-footprint disjointness alone. -/
theorem Forest.scalarArrayStore {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (target : Nat) (elem : Ty) (a a' : Arr)
    (ho : h.get target = some (.arr elem a)) (ha : ScalarArray a) (hb : ScalarArray a')
    (hread : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    Forest doc id entry receiver (h.set target (.arr elem a')) st roots := by
  let h' := h.set target (.arr elem a')
  have he := scalarArray_edges h target elem a a' ho ha hb
  have hf := scalarArray_fp doc h target elem a a' ho ha hb
  have hr := val_reach_of_edges h h' he
  refine ⟨?_,?_,?_,?_,forest.building,?_,?_,?_⟩
  · intro r hm
    exact tree_of_edges_fp doc h h' r.value he (hf r.value) (forest.trees r hm)
  · exact forest.apart.imp fun {r q} hsep =>
      ⟨fun n hn hq => hsep.1 n ((hf r.value n).mp hn) ((hf q.value n).mp hq),
        fun hb n hv hn => hsep.2.1 hb n hv ((hr q.value n).mp hn),
        fun hb n hv hn => hsep.2.2 hb n hv ((hr r.value n).mp hn)⟩
  · intro r hm n hn hs
    exact forest.slots r hm n ((hf r.value n).mp hn)
      ((slotReach_of_edges doc id h h' st he n).mp hs)
  · intro r hm
    exact scalarArray_ready doc h target elem a a' ho ha hb r (forest.ready r hm)
  · intro r hm hb n hv hs
    exact forest.buildingSlots r hm hb n hv ((slotReach_of_edges doc id h h' st he n).mp hs)
  · apply heapFrame_trans entry.heap h h' _ forest.reads
    apply heap_set_frame
    intro n hn
    exact hread n hn.1 hn.2
  · exact keepsValues_set_array doc entry.heap h receiver target elem a (.arr elem a') forest.values ho

end Sem.Tv
