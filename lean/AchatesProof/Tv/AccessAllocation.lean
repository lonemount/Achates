import AchatesProof.Tv.AccessHeap
import AchatesProof.Tv.NestedForest
import AchatesProof.Tv.Path

/-! Access preservation through the actual allocators. Protected identities
must be stored in the old heap: freshness alone says nothing about an
arbitrary set of natural numbers. No heap-typing premise is needed here. -/
namespace Sem.Tv
open Ir

def ScopeStored (h : Heap) (scope : Nat → Prop) : Prop :=
  ∀ n, scope n → ∃ obj, h.get n = some obj

theorem ScopeStored.extend {h h' : Heap} {scope : Nat → Prop}
    (stored : ScopeStored h scope) (ext : HeapExtension h h') : ScopeStored h' scope := by
  intro n hn
  obtain ⟨obj,ho⟩ := stored n hn
  exact ⟨obj,ext n obj ho⟩

/-- Every edge introduced by an allocation leads to a value safe in the
old heap. This includes a parent allocated after its fresh children. -/
theorem heap_alloc_avoids (h h' : Heap) (scope : Nat → Prop) (obj : Obj) (fresh : Nat)
    (stored : ScopeStored h scope) (ha : h.alloc obj = some (h',fresh))
    (edges : ∀ slot b, Edge h' fresh slot b → Avoids h scope (.ref (some b))) :
    HeapFrame h h' scope ∧
      (∀ v, Avoids h scope v → Avoids h' scope v) ∧ Avoids h' scope (.ref (some fresh)) := by
  have absent := heap_alloc_fresh h h' obj fresh ha
  have safe := avoids_unallocated h scope fresh stored absent
  have transport : ∀ v, Avoids h scope v → Avoids h' scope v := by
    apply avoids_update h h' scope
    intro a slot b hv he
    by_cases eq : a = fresh
    · subst a; exact edges slot b he
    · exact hv.descendant (.step .refl slot
        ((edge_of_get_eq h h' a b slot (heap_alloc_frame h h' obj fresh ha a eq)).mp he))
  refine ⟨heap_alloc_frame h h' obj fresh ha |> fun frame => ?_,transport,transport _ safe⟩
  intro n hn
  apply frame n
  intro eq
  subst n
  obtain ⟨old,ho⟩ := stored fresh hn
  rw [absent] at ho
  cases ho

theorem heap_alloc_leaf_avoids (h h' : Heap) (scope : Nat → Prop) (obj : Obj) (fresh : Nat)
    (stored : ScopeStored h scope) (ha : h.alloc obj = some (h',fresh)) (leaf : LeafObject obj) :
    HeapFrame h h' scope ∧
      (∀ v, Avoids h scope v → Avoids h' scope v) ∧ Avoids h' scope (.ref (some fresh)) :=
  heap_alloc_avoids h h' scope obj fresh stored ha (by
    intro slot b he
    exact False.elim (leaf_no_edge h' fresh b obj slot (heap_alloc_get h h' obj fresh ha) leaf he))

theorem allocDims_avoids (ty : Ty) (ns : List JInt) (h h' : Heap) (scope : Nat → Prop)
    (fresh : Nat) (stored : ScopeStored h scope) (ha : allocDims ty ns h = some (h',fresh)) :
    (∀ v, Avoids h scope v → Avoids h' scope v) ∧ Avoids h' scope (.ref (some fresh)) := by
  induction ns generalizing ty h h' fresh with
  | nil => cases ty <;> cases ha
  | cons n rest ih =>
    cases ty <;> try cases ha
    case arr elem =>
      cases rest with
      | nil =>
        change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',fresh) at ha
        obtain ⟨a,hp,ha⟩ := Option.bind_eq_some_iff.mp ha
        exact (heap_alloc_leaf_avoids h h' scope (.arr elem a) fresh stored ha
          (scalarArray_leaf elem a (primitiveArray_ready_scalar elem n a hp).1)).2
      | cons next tail =>
        let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
          fun acc _ => do
            let (heap,id) ← allocDims elem (next :: tail) acc.1
            return (heap,some id :: acc.2)
        let P : Heap × List (Option Nat) → Prop := fun acc =>
          ScopeStored acc.1 scope ∧
          (∀ v, Avoids h scope v → Avoids acc.1 scope v) ∧
          ∀ r ∈ acc.2, Avoids acc.1 scope (.ref r)
        change (do
          let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
          let refs := refs.reverse
          if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) =
            some (h',fresh) at ha
        obtain ⟨⟨mid,refs⟩,folded,ha⟩ := Option.bind_eq_some_iff.mp ha
        have invariant : P (mid,refs) := by
          apply foldlM_invariant (List.replicate n.toNat ()) step P _ (h,[]) (mid,refs)
            ⟨stored,fun _ hv => hv,by simp⟩ folded
          intro before u after hb hr
          obtain ⟨⟨heap,id⟩,hc,hr⟩ := Option.bind_eq_some_iff.mp hr
          cases hr
          have child := ih elem before.1 heap id hb.1 hc
          refine ⟨hb.1.extend (allocDims_extension elem (next :: tail) before.1 heap id hc),
            fun v hv => child.1 v (hb.2.1 v hv),?_⟩
          intro r hm
          rcases List.mem_cons.mp hm with eq | mem
          · subst r; exact child.2
          · exact child.1 _ (hb.2.2 r mem)
        dsimp only at ha
        split at ha
        · rename_i bound
          have parent := heap_alloc_avoids mid h' scope (.arr elem (.refs ⟨refs.reverse,bound⟩))
            fresh invariant.1 ha (by
              intro slot b he
              cases slot with
              | field key => simp only [Edge,heap_alloc_get mid h' _ fresh ha] at he
              | elem index =>
                simp only [Edge,heap_alloc_get mid h' _ fresh ha] at he
                exact invariant.2.2 (some b) (List.mem_reverse.mp (List.mem_of_getElem? he)))
          exact ⟨fun v hv => parent.2.1 v (invariant.2.1 v hv),parent.2.2⟩
        · cases ha

theorem allocArray_avoids (ty : Ty) (ns : List JInt) (h h' : Heap) (scope : Nat → Prop)
    (fresh : Nat) (stored : ScopeStored h scope) (ha : allocArray ty ns h = some (h',fresh)) :
    (∀ v, Avoids h scope v → Avoids h' scope v) ∧ Avoids h' scope (.ref (some fresh)) :=
  allocDims_avoids ty ns h h' scope fresh stored (allocArray_dims ty ns h h' fresh ha)

theorem zero_not_nonnull (doc : Doc) (ty : Ty) (n : Nat) : zero doc ty ≠ some (.ref (some n)) := by
  cases ty <;> simp only [zero]
  all_goals try { intro he; cases he }
  all_goals split <;> intro he <;> cases he

theorem allocObject_leaf (doc : Doc) (cls : String) (h h' : Heap) (fresh : Nat)
    (ha : allocObject doc cls h = some (h',fresh)) :
    ∃ fields, h.alloc (.obj cls fields) = some (h',fresh) ∧ LeafObject (.obj cls fields) := by
  unfold allocObject at ha
  obtain ⟨c,_,ha⟩ := Option.bind_eq_some_iff.mp ha
  split at ha
  · cases ha
  · obtain ⟨fs,_,ha⟩ := Option.bind_eq_some_iff.mp ha
    obtain ⟨fields,hfields,ha⟩ := Option.bind_eq_some_iff.mp ha
    refine ⟨fields,ha,?_⟩
    intro key n hk
    have member := lookup_mem fields key (.ref (some n)) hk
    obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp member
    obtain ⟨kv,_,hv⟩ := mapM_get_inv _ fs fields i (key,.ref (some n)) hfields hi
    obtain ⟨v,hv,eq⟩ := Option.bind_eq_some_iff.mp hv
    cases eq
    exact zero_not_nonnull doc kv.2.ty n hv

theorem allocObject_avoids (doc : Doc) (cls : String) (h h' : Heap) (scope : Nat → Prop)
    (fresh : Nat) (stored : ScopeStored h scope) (ha : allocObject doc cls h = some (h',fresh)) :
    HeapExtension h h' ∧
      (∀ v, Avoids h scope v → Avoids h' scope v) ∧ Avoids h' scope (.ref (some fresh)) := by
  obtain ⟨fields,ha,leaf⟩ := allocObject_leaf doc cls h h' fresh ha
  exact ⟨heapExtension_alloc h h' (.obj cls fields) fresh ha,
    (heap_alloc_leaf_avoids h h' scope (.obj cls fields) fresh stored ha leaf).2⟩

/-- This rule includes field/element loads and every allocation arm. Calls
remain in the executor's mutual block, where `evalAssign` cannot run them. -/
theorem evalAssign_avoids (doc : Doc) (s after : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals)
    (stored : ScopeStored s.heap scope) (e : Ir.Expr) (v : Val)
    (statics : ∀ cls name ty, e = .load (.static cls name ty) → ∀ value,
      lookup s.statics ⟨cls,name,ty⟩ = some value → Avoids s.heap scope value)
    (he : evalAssign doc s e = some (after,v)) :
    after.locals = s.locals ∧ after.statics = s.statics ∧ HeapExtension s.heap after.heap ∧
      (∀ value, Avoids s.heap scope value → Avoids after.heap scope value) ∧ Avoids after.heap scope v := by
  cases e with
  | load p =>
    obtain ⟨value,hv,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ⟨rfl,rfl,heapExtension_refl s.heap,fun _ hv => hv,
      readPlace_avoids doc s scope locals p v (fun cls name ty eq =>
        statics cls name ty (congrArg Ir.Expr.load eq)) hv⟩
  | new cls =>
    obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ⟨rfl,rfl,allocObject_avoids doc cls s.heap heap scope fresh stored ha⟩
  | newarray ty count =>
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases value with
    | int n =>
      obtain ⟨⟨leaf,dims⟩,_,he⟩ := Option.bind_eq_some_iff.mp he
      dsimp only at he
      split at he
      · cases he
      · obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
        cases he
        exact ⟨rfl,rfl,allocArray_extension ty [n] s.heap heap fresh ha,
          allocArray_avoids ty [n] s.heap heap scope fresh stored ha⟩
    | _ => cases he
  | multianewarray ty es =>
    dsimp only [evalAssign] at he
    split at he
    · cases he
    · obtain ⟨values,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨ns,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
      cases he
      exact ⟨rfl,rfl,allocArray_extension ty ns s.heap heap fresh ha,
        allocArray_avoids ty ns s.heap heap scope fresh stored ha⟩
  | call _ _ _ => cases he
  | _ =>
    obtain ⟨value,hv,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ⟨rfl,rfl,heapExtension_refl s.heap,fun _ hv => hv,
      evalE_avoids doc s scope locals _ v hv⟩

end Sem.Tv
