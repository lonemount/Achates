import AchatesProof.Tv.NestedForest
import AchatesProof.Tv.AbsFrame

/-! Pairwise abstraction of the child fold. Distinct heap children may
abstract to the same model row; the fold never identifies their addresses.
Only the existing library Abs rows and their frame laws are used. -/
namespace Sem.Tv
open Ir

theorem foldlM_measure {α β : Type} (xs : List α) (f : β → α → Option β) (size : β → Nat)
    (step : ∀ before a after, f before a = some after → size after = size before + 1)
    (before after : β) (hr : xs.foldlM f before = some after) :
    size after = size before + xs.length := by
  induction xs generalizing before with
  | nil => have eq := Option.some.inj hr; subst after; simp
  | cons a rest ih =>
    rw [List.foldlM_cons] at hr
    cases hs : f before a with
    | none => simp [hs] at hr
    | some mid =>
      have tail := ih mid (by simpa only [hs,Bind.bind,Option.bind] using hr)
      have count := step before a mid hs
      simp only [List.length_cons]
      omega

theorem mapM_constant {α β : Type} (xs : List α) (f : α → Option β) (value : β)
    (hf : ∀ x ∈ xs, f x = some value) : xs.mapM f = some (List.replicate xs.length value) := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    simp only [List.mapM_cons,hf x (by simp),ih (fun a ha => hf a (by simp [ha])),
      List.length_cons,List.replicate_succ]
    rfl

theorem arrayShape_is_arr (ty leaf : Ty) (dims : Nat) (hs : ty.arrayShape = some (leaf,dims)) :
    ∃ elem, ty = .arr elem := by
  cases ty <;> try { cases hs }
  exact ⟨_,rfl⟩

/-- The terminal dimension uses its actual primitive row. -/
theorem allocDims_abs_leaf {α : Type} [Abs α] (doc : Doc) (elem : Ty) (n : JInt)
    (h h' : Heap) (root : Nat) (value : α)
    (row : ∀ heap a id, primitiveArray elem n = some a → heap.get id = some (.arr elem a) →
      Abs.abs (α := α) doc heap (.ref (some id)) = some value)
    (ha : allocDims (.arr elem) [n] h = some (h',root)) :
    Abs.abs (α := α) doc h' (.ref (some root)) = some value := by
  change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',root) at ha
  cases hp : primitiveArray elem n with
  | none => simp [hp] at ha
  | some a =>
    have last : h.alloc (.arr elem a) = some (h',root) := by
      simpa only [hp,Bind.bind,Option.bind] using ha
    exact row h' a root hp (heap_alloc_get h h' (.arr elem a) root last)

/-- Each child has the same model row but is allocated independently. The
child row is framed through later siblings and the parent allocation. -/
theorem allocDims_abs_refs {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (elem leaf : Ty) (dims : Nat) (n : JInt) (ns : List JInt)
    (h h' : Heap) (root : Nat) (value : α) (ht : h.typed doc)
    (hs : elem.arrayShape = some (leaf,dims)) (hd : dims = ns.length) (hne : ns ≠ [])
    (carrier : carrierMatches elem (Abs.descr (α := α)).ty = true)
    (child : ∀ before after id, before.typed doc → allocDims elem ns before = some (after,id) →
      Abs.abs (α := α) doc after (.ref (some id)) = some value)
    (ha : allocDims (.arr elem) (n :: ns) h = some (h',root)) :
    Abs.abs (α := JArrayRef α) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat value)) := by
  obtain ⟨sub,helem⟩ := arrayShape_is_arr elem leaf dims hs
  cases ns with
  | nil => exact False.elim (hne rfl)
  | cons next tail =>
    let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
      fun acc _ => do
        let (heap,id) ← allocDims elem (next :: tail) acc.1
        return (heap,some id :: acc.2)
    let P : Heap × List (Option Nat) → Prop := fun acc =>
      acc.1.typed doc ∧ ∀ r ∈ acc.2, accepts doc acc.1 elem (.ref r) = true ∧
        Abs.abs (α := α) doc acc.1 (.ref r) = some value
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
        apply foldlM_invariant (List.replicate n.toNat ()) step P _ (h,[]) (mid,refs) ⟨ht,by simp⟩ folded
        intro before u after hb hr
        cases childRun : allocDims elem (next :: tail) before.1 with
        | none => simp only [step,childRun,Bind.bind,Option.bind] at hr; cases hr
        | some childPair =>
          obtain ⟨childHeap,childId⟩ := childPair
          have eq : (childHeap,some childId :: before.2) = after := by
            simpa only [step,childRun,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using hr
          subst after
          have checked := allocDims_typed doc elem leaf dims (next :: tail)
            before.1 childHeap childId hb.1 hs hd childRun
          have ext := allocDims_extension elem (next :: tail) before.1 childHeap childId childRun
          refine ⟨checked.1,?_⟩
          intro r hm
          rcases List.mem_cons.mp hm with rfl | hm
          · exact ⟨checked.2,child before.1 childHeap childId hb.1 childRun⟩
          · have prior := hb.2 r hm
            have located := located_of_accepts doc before.1 elem (.ref r) hb.1 prior.1
            exact ⟨accepts_of_tags doc before.1 childHeap elem (.ref r) ext.tags prior.1,
              ((law doc before.1 childHeap (.ref r) (ext.located_frame (.ref r) located)).1).trans prior.2⟩
      have length : refs.length = n.toNat := by
        have count := foldlM_measure (List.replicate n.toNat ()) step (fun acc => acc.2.length) ?_
          (h,[]) (mid,refs) folded
        · simpa only [List.length_nil,List.length_replicate,Nat.zero_add] using count
        · intro before u after hr
          cases childRun : allocDims elem (next :: tail) before.1 with
          | none => simp only [step,childRun,Bind.bind,Option.bind] at hr; cases hr
          | some childPair =>
            obtain ⟨childHeap,childId⟩ := childPair
            have eq : (childHeap,some childId :: before.2) = after := by
              simpa only [step,childRun,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using hr
            subst after
            rfl
      simp only [folded,Bind.bind,Option.bind] at ha
      split at ha
      · rename_i bound
        apply abs_array doc h' root elem (.refs ⟨refs.reverse,bound⟩) (JArray.filled n.toNat value)
          (heap_alloc_get mid h' _ root ha) carrier (by rw [helem]; rfl)
        change (refs.reverse.map Val.ref).mapM (Abs.abs (α := α) doc h') = _
        have maps := mapM_constant (refs.reverse.map Val.ref) (Abs.abs (α := α) doc h') value ?_
        · have size : n.toNat ≤ 2147483647 := by simpa only [List.length_reverse,length] using bound
          simpa only [List.length_map,List.length_reverse,length,JArray.filled,Nat.min_eq_left size] using maps
        · intro v hv
          obtain ⟨r,hm,rfl⟩ := List.mem_map.mp hv
          have prior := invariant.2 r (List.mem_reverse.mp hm)
          have loc := located_of_accepts doc mid elem (.ref r) invariant.1 prior.1
          have ext := heapExtension_alloc mid h' (.arr elem (.refs ⟨refs.reverse,bound⟩)) root ha
          exact ((law doc mid h' (.ref r) (ext.located_frame (.ref r) loc)).1).trans prior.2
      · cases ha

theorem allocDims_abs_i (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .I) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef JInt) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat 0)) := by
  apply allocDims_abs_leaf doc .I n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayI_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_iarray doc heap id _ ho

theorem allocDims_abs_j (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .J) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef JLong) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat 0)) := by
  apply allocDims_abs_leaf doc .J n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayJ_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_jarray doc heap id _ ho

theorem allocDims_abs_z (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .Z) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef Bool) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat false)) := by
  apply allocDims_abs_leaf doc .Z n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayZ_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_zarray doc heap id _ ho

theorem allocDims_abs_b (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .B) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef JByte) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat 0)) := by
  apply allocDims_abs_leaf doc .B n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayB_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_barray doc heap id _ ho

theorem allocDims_abs_s (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .S) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef JShort) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat 0)) := by
  apply allocDims_abs_leaf doc .S n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayS_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_sarray doc heap id _ ho

theorem allocDims_abs_c (doc : Doc) (n : JInt) (h h' : Heap) (root : Nat)
    (ha : allocDims (.arr .C) [n] h = some (h',root)) :
    Abs.abs (α := JArrayRef JChar) doc h' (.ref (some root)) =
      some (some (JArray.filled n.toNat 0)) := by
  apply allocDims_abs_leaf doc .C n h h' root _ ?_ ha
  intro heap a id hp ho
  simp only [primitiveArray,Java.newarrayC_def] at hp
  split at hp
  · cases hp
  · cases hp
    exact abs_carray doc heap id _ ho

end Sem.Tv
