import AchatesProof.Tv.FreshArrays

/-! The complete bottom-up allocator produces a fresh forest component.
Children are kept as distinct, unattached identities while folding, then
consumed by the parent's indexed reference slots. -/
namespace Sem.Tv
open Ir

theorem primitiveArray_ready_scalar (elem : Ty) (n : JInt) (a : Arr)
    (ha : primitiveArray elem n = some a) : ScalarArray a ∧ ArrayReady (.arr elem a) := by
  cases elem <;> simp only [primitiveArray] at ha
  all_goals try { cases ha }
  all_goals
    obtain ⟨xs,_,he⟩ := Option.map_eq_some_iff.mp ha
    cases he
    exact ⟨trivial,trivial⟩

theorem allocDims_freshArrays (doc : Doc) (ty leaf : Ty) (dims : Nat) (ns : List JInt)
    (h h' : Heap) (root : Nat) (ht : h.typed doc)
    (hs : ty.arrayShape = some (leaf,dims)) (hd : dims = ns.length)
    (ha : allocDims ty ns h = some (h',root)) : FreshArrays h h' := by
  induction ns generalizing ty dims h h' root with
  | nil => cases ty <;> simp [allocDims] at ha
  | cons n rest ih =>
    cases ty <;> try { simp only [allocDims] at ha; cases ha }
    case arr elem =>
      cases rest with
      | nil =>
        change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',root) at ha
        cases hp : primitiveArray elem n with
        | none => simp [hp] at ha
        | some a =>
          have last : h.alloc (.arr elem a) = some (h',root) := by
            simpa only [hp,Bind.bind,Option.bind] using ha
          have good := primitiveArray_ready_scalar elem n a hp
          exact FreshArrays.alloc_leaf h h' (.arr elem a) root last good.2
            (scalarArray_leaf elem a good.1)
      | cons next tail =>
        obtain ⟨_,count,_,hchild,hcount⟩ := arrayShape_tail elem leaf dims n (next :: tail) hs hd (by simp)
        let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
          fun acc _ => do
            let (heap,id) ← allocDims elem (next :: tail) acc.1
            return (heap,some id :: acc.2)
        let children : Heap → List (Option Nat) → Prop := fun heap refs =>
          ∀ r ∈ refs, ∃ id obj, r = some id ∧ h.get id = none ∧ heap.get id = some obj ∧
            ∀ a s, h.get a = none → ¬ Edge heap a s id
        let P : Heap × List (Option Nat) → Prop := fun acc =>
          acc.1.typed doc ∧ FreshArrays h acc.1 ∧ acc.2.Nodup ∧ children acc.1 acc.2
        change (do
          let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
          let refs := refs.reverse
          if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) =
            some (h',root) at ha
        cases folded : (List.replicate n.toNat ()).foldlM step (h,[]) with
        | none => simp only [folded,Bind.bind,Option.bind] at ha; cases ha
        | some pair =>
          obtain ⟨mid,refs⟩ := pair
          have invariant : P (mid,refs) := by
            apply foldlM_invariant (List.replicate n.toNat ()) step P _ (h,[]) (mid,refs)
              ⟨ht,freshArrays_refl h,by simp,by simp [children]⟩ folded
            intro before u after hb hr
            cases childRun : allocDims elem (next :: tail) before.1 with
            | none => simp only [step,childRun,Bind.bind,Option.bind] at hr; cases hr
            | some childPair =>
              obtain ⟨childHeap,childId⟩ := childPair
              have eq : (childHeap,some childId :: before.2) = after := by
                simpa only [step,childRun,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using hr
              subst after
              have typed := (allocDims_typed doc elem leaf count (next :: tail)
                before.1 childHeap childId hb.1 hchild hcount childRun).1
              have region := ih elem count before.1 childHeap childId hb.1 hchild hcount childRun
              have combined := hb.2.1.trans region hb.1
              have result := allocDims_result elem (next :: tail) before.1 childHeap childId childRun
              have fresh : h.get childId = none := by
                cases old : h.get childId with
                | none => rfl
                | some obj =>
                  have stored := hb.2.1.extension childId obj old
                  rw [result.1] at stored
                  cases stored
              have last : childHeap.next = childId + 1 := by
                obtain ⟨prior,childElem,a,_,last⟩ := allocDims_last elem (next :: tail) before.1 childHeap childId childRun
                exact (heap_alloc_identity prior childHeap (.arr childElem a) childId last).2
              refine ⟨typed,combined,?_,?_⟩
              · apply List.nodup_cons.mpr
                refine ⟨?_,hb.2.2.1⟩
                intro hm
                obtain ⟨id,obj,eq,_,stored,_⟩ := hb.2.2.2 (some childId) hm
                cases eq
                rw [result.1] at stored
                cases stored
              · intro r hm
                rcases List.mem_cons.mp hm with eq | hm
                · subst r
                  obtain ⟨childElem,a,ho⟩ := result.2
                  exact ⟨childId,.arr childElem a,rfl,fresh,ho,
                    fun a s _ => combined.root_free ht typed childId fresh last a s⟩
                · obtain ⟨id,obj,eq,hn,ho,free⟩ := hb.2.2.2 r hm
                  exact ⟨id,obj,eq,hn,region.extension id obj ho,region.free_frame id obj ho free⟩
          simp only [folded,Bind.bind,Option.bind] at ha
          split at ha
          · rename_i bound
            apply invariant.2.1.alloc_refs invariant.1 elem ⟨refs.reverse,bound⟩ root ha
            · apply List.pairwise_reverse.mpr
              exact invariant.2.2.1.imp (fun hne => Ne.symm hne)
            · intro r hr
              exact invariant.2.2.2 r (List.mem_reverse.mp hr)
          · cases ha

theorem allocArray_freshArrays (doc : Doc) (ty : Ty) (ns : List JInt) (h h' : Heap) (root : Nat)
    (ht : h.typed doc) (ha : allocArray ty ns h = some (h',root)) : FreshArrays h h' := by
  obtain ⟨leaf,dims,hs,hd,_⟩ := allocArray_checks ty ns h h' root ha
  exact allocDims_freshArrays doc ty leaf dims ns h h' root ht hs hd
    (allocArray_dims ty ns h h' root ha)

/-- Add the whole new subtree as one live root. Every old root and read slot
is located in the old heap, so the fresh component cannot meet it. -/
theorem HeapState.allocArray {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (ty : Ty) (ns : List JInt) (root : Nat)
    (ha : allocArray ty ns h = some (h',root)) :
    HeapState doc id entry receiver h' st (⟨.ref (some root),false,false⟩ :: roots) := by
  let r : LiveRoot := ⟨.ref (some root),false,false⟩
  have region := allocArray_freshArrays doc ty ns h h' root state.typed ha
  have typed := allocArray_typed doc ty ns h h' root state.typed ha
  have fresh := (allocArray_result ty ns h h' root ha).1
  have old := state.allocArray_frame ty ns root ha
  have apart : ∀ q ∈ roots, ∀ n, reach h' r.value n → ¬ reach h' q.value n := by
    intro q hq n hn hqreach
    have hf := region.extension.located_frame q.value (state.rootsLocated q hq)
    have prior := (val_reach_of_frame h h' q.value hf n).mp hqreach
    obtain ⟨obj,ho⟩ := state.rootsLocated q hq n prior
    rw [(region.reachable root fresh n hn).1] at ho
    cases ho
  have slots : ∀ n, reach h' r.value n → ¬ slotReach doc id h' st n := by
    intro n hn hslot
    have hf : HeapFrame h h' (slotReach doc id h st) := by
      intro x hx
      obtain ⟨stored,hs⟩ := state.slotsLocated x hx
      exact (region.extension x stored hs).trans hs.symm
    have prior := (slotReach_frame doc id h h' st hf n).mp hslot
    obtain ⟨obj,ho⟩ := state.slotsLocated n prior
    rw [(region.reachable root fresh n hn).1] at ho
    cases ho
  refine ⟨old.forest.cons r (region.tree doc root fresh) ?_ ?_ (region.ready doc root fresh)
    (by intro impossible; cases impossible) (by intro impossible; cases impossible),
    typed.1,old.domain,?_,old.slotsLocated,old.entrySlotsLocated⟩
  · intro q hq
    refine ⟨?_,?_,?_⟩
    · exact fun n hn hqreach => apart q hq n hn.1 hqreach.1
    · intro impossible; cases impossible
    · intro _ n he hn
      exact apart q hq n hn (by rw [he,reach]; exact Reach.refl)
  · intro n hn
    exact slots n hn.1
  · intro q hq
    rcases List.mem_cons.mp hq with eq | hq
    · subst q
      exact located_of_accepts doc h' ty r.value typed.1 typed.2
    · exact old.rootsLocated q hq

end Sem.Tv
