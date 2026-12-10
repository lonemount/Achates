import AchatesProof.Tv.AccessAllocation

/-! Identity origins in the interpreter. `next` increases by exactly one at
each successful allocation; stores keep all heap keys. Every new stored
identity therefore lies in the interval traversed by those allocations. -/
namespace Sem.Tv
open Ir

structure HeapOrigin (before after : Heap) : Prop where
  next : before.next ≤ after.next
  fresh : ∀ n obj, after.get n = some obj → before.get n = none →
    before.next ≤ n ∧ n < after.next

theorem heapOrigin_refl (h : Heap) : HeapOrigin h h := by
  refine ⟨Nat.le_refl _,?_⟩
  intro n obj ho hn
  rw [hn] at ho
  cases ho

theorem HeapOrigin.trans {a b c : Heap} (left : HeapOrigin a b) (right : HeapOrigin b c) :
    HeapOrigin a c := by
  refine ⟨Nat.le_trans left.next right.next,?_⟩
  intro n obj ho hn
  cases mid : b.get n with
  | none =>
    have fresh := right.fresh n obj ho mid
    exact ⟨Nat.le_trans left.next fresh.1,fresh.2⟩
  | some old =>
    have fresh := left.fresh n old mid hn
    exact ⟨fresh.1,Nat.lt_of_lt_of_le fresh.2 right.next⟩

theorem heapOrigin_set (h : Heap) (target : Nat) (obj : Obj) : HeapOrigin h (h.set target obj) := by
  refine ⟨Nat.le_refl _,?_⟩
  intro n stored ho hn
  rw [heap_get_set,hn] at ho
  split at ho <;> cases ho

theorem heapOrigin_alloc (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : HeapOrigin h h' := by
  obtain ⟨hid,hnext⟩ := heap_alloc_identity h h' obj fresh ha
  refine ⟨by omega,?_⟩
  intro n stored ho hn
  obtain ⟨eq,_⟩ := heap_alloc_new h h' obj fresh n stored ha hn ho
  omega

theorem allocDims_origin (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocDims ty ns h = some (h',fresh)) : HeapOrigin h h' := by
  induction ns generalizing ty h h' fresh with
  | nil => cases ty <;> cases ha
  | cons n rest ih =>
    cases ty <;> try cases ha
    case arr elem =>
      cases rest with
      | nil =>
        change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',fresh) at ha
        obtain ⟨a,_,ha⟩ := Option.bind_eq_some_iff.mp ha
        exact heapOrigin_alloc h h' (.arr elem a) fresh ha
      | cons next tail =>
        let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
          fun acc _ => do
            let (heap,id) ← allocDims elem (next :: tail) acc.1
            return (heap,some id :: acc.2)
        change (do
          let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
          let refs := refs.reverse
          if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) =
            some (h',fresh) at ha
        obtain ⟨⟨mid,refs⟩,folded,ha⟩ := Option.bind_eq_some_iff.mp ha
        have invariant : HeapOrigin h mid := by
          apply foldlM_invariant (List.replicate n.toNat ()) step (fun acc => HeapOrigin h acc.1)
            _ (h,[]) (mid,refs) (heapOrigin_refl h) folded
          intro before u after hb hr
          obtain ⟨⟨heap,id⟩,hc,hr⟩ := Option.bind_eq_some_iff.mp hr
          cases hr
          exact hb.trans (ih elem before.1 heap id hc)
        dsimp only at ha
        split at ha
        · exact invariant.trans (heapOrigin_alloc mid h' _ fresh ha)
        · cases ha

theorem allocArray_origin (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) : HeapOrigin h h' :=
  allocDims_origin ty ns h h' fresh (allocArray_dims ty ns h h' fresh ha)

theorem allocObject_origin (doc : Doc) (cls : String) (h h' : Heap) (fresh : Nat)
    (ha : allocObject doc cls h = some (h',fresh)) : HeapOrigin h h' := by
  obtain ⟨fields,ha,_⟩ := allocObject_leaf doc cls h h' fresh ha
  exact heapOrigin_alloc h h' (.obj cls fields) fresh ha

theorem storePlace_origin (doc : Doc) (s after : St) (p : Place) (v : Val)
    (hs : storePlace doc s p v = some after) : HeapOrigin s.heap after.heap := by
  obtain ⟨_,_,target,obj,hh,_⟩ := storePlace_effect doc s after (fun _ => False)
    (by intro name value hv n hn hs; exact hs) p v hs
  rw [hh]
  exact heapOrigin_set s.heap target obj

theorem evalAssign_origin (doc : Doc) (s after : St) (e : Ir.Expr) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : HeapOrigin s.heap after.heap := by
  cases e with
  | load p =>
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact heapOrigin_refl s.heap
  | new cls =>
    obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact allocObject_origin doc cls s.heap heap fresh ha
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
        exact allocArray_origin ty [n] s.heap heap fresh ha
    | _ => cases he
  | multianewarray ty es =>
    dsimp only [evalAssign] at he
    split at he
    · cases he
    · obtain ⟨values,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨ns,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
      cases he
      exact allocArray_origin ty ns s.heap heap fresh ha
  | call _ _ _ => cases he
  | _ =>
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact heapOrigin_refl s.heap

end Sem.Tv
