import AchatesProof.Tv.ForestStore

/-! Scalar field updates retain declaring-class keys and introduce no
reference edges. Entry value objects are preserved only for an owned target
or for the actual constructor receiver; the ordinary value row is immutable. -/
namespace Sem.Tv
open Ir

def ScalarValue : Val → Prop
  | .ref _ => False
  | _ => True

def replaceField (fields : List (InstanceKey × Val)) (key : InstanceKey) (value : Val) :=
  fields.map fun kv => if kv.1 == key then (kv.1,value) else kv

theorem lookup_replaceField (fields : List (InstanceKey × Val)) (target key : InstanceKey)
    (value : Val) : lookup (replaceField fields target value) key =
      if key == target then (lookup fields key).map (fun _ => value) else lookup fields key := by
  induction fields with
  | nil => simp [replaceField,lookup]
  | cons kv rest ih =>
    obtain ⟨k,v⟩ := kv
    by_cases hkt : k = target <;> by_cases hkk : k = key <;> by_cases hkey : key = target <;>
      simp_all [replaceField,lookup]

theorem scalarField_edges (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (old value : Val)
    (ho : h.get target = some (.obj cls fields)) (hk : lookup fields key = some old)
    (hs : ScalarValue old) (hv : ScalarValue value) :
    ∀ n slot child,
      Edge (h.set target (.obj cls (replaceField fields key value))) n slot child ↔ Edge h n slot child := by
  intro n slot child
  by_cases hn : n = target
  · subst n
    simp only [Edge,heap_get_set_same h target _ _ ho,ho]
    cases slot with
    | elem _ => rfl
    | field k =>
      change lookup (replaceField fields key value) k = some (.ref (some child)) ↔
        lookup fields k = some (.ref (some child))
      rw [lookup_replaceField]
      by_cases he : k = key
      · subst k
        simp only [BEq.rfl, ↓reduceIte, hk, Option.map_some]
        cases old <;> cases value <;> simp_all [ScalarValue]
      · simp only [beq_iff_eq,he,↓reduceIte]
  · simp only [Edge,heap_get_set,beq_iff_eq,hn,↓reduceIte]

theorem scalarField_fp (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (old value : Val)
    (ho : h.get target = some (.obj cls fields)) (hk : lookup fields key = some old)
    (hs : ScalarValue old) (hv : ScalarValue value) (v : Val) (n : Nat) :
    fp doc (h.set target (.obj cls (replaceField fields key value))) v n ↔ fp doc h v n := by
  have hr := val_reach_of_edges h (h.set target (.obj cls (replaceField fields key value)))
    (scalarField_edges h target cls fields key old value ho hk hs hv) v n
  unfold fp
  rw [hr]
  by_cases hn : n = target
  · subst n
    rw [heap_get_set_same h target _ _ ho,ho]
  · simp only [heap_get_set,beq_iff_eq,hn,↓reduceIte]

theorem scalarField_ready (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (old value : Val)
    (ho : h.get target = some (.obj cls fields)) (hk : lookup fields key = some old)
    (hs : ScalarValue old) (hv : ScalarValue value) (r : LiveRoot) (hr : RootReady doc h r) :
    RootReady doc (h.set target (.obj cls (replaceField fields key value))) r := by
  refine ⟨hr.1,?_⟩
  intro n hn
  have oldReach := (val_reach_of_edges h (h.set target (.obj cls (replaceField fields key value)))
    (scalarField_edges h target cls fields key old value ho hk hs hv) r.value n).mp hn
  by_cases hnt : n = target
  · subst n
    rw [heap_get_set_same h target _ _ ho]
    intro decls k f hd hf ht hnull hb
    rw [lookup_replaceField]
    by_cases he : k = key
    · subst k
      simp only [BEq.rfl,↓reduceIte,hk,Option.map_some]
      cases value <;> simp_all [ScalarValue]
    · simp only [beq_iff_eq,he,↓reduceIte]
      have hready := hr.2 target oldReach
      simp only [ho] at hready
      exact hready decls k f hd hf ht hnull hb
  · have hg : (h.set target (.obj cls (replaceField fields key value))).get n = h.get n := by
      simp only [heap_get_set,beq_iff_eq,hnt,↓reduceIte]
    simpa only [hg] using hr.2 n oldReach

theorem Forest.scalarFieldStore {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (old value : Val)
    (ho : h.get target = some (.obj cls fields)) (hk : lookup fields key = some old)
    (hs : ScalarValue old) (hv : ScalarValue value)
    (hc : valueClass doc cls = false ∨ receiver = some target)
    (hread : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    Forest doc id entry receiver (h.set target (.obj cls (replaceField fields key value))) st roots := by
  apply forest.sameGraph
    (scalarField_edges h target cls fields key old value ho hk hs hv)
    (scalarField_fp doc h target cls fields key old value ho hk hs hv)
  · intro r hm
    exact scalarField_ready doc h target cls fields key old value ho hk hs hv r (forest.ready r hm)
  · apply heap_set_frame
    intro n hn
    exact hread n hn.1 hn.2
  · rcases hc with hc | hc
    · exact keepsValues_set_owned doc entry.heap h receiver target cls fields _ forest.values ho hc
    · subst receiver
      exact keepsValues_set_receiver doc entry.heap h target _ forest.values

end Sem.Tv
