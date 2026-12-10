import AchatesProof.Tv.NestedAllocation

/-! Typing of the complete array allocator, including an empty outer row.
The descriptor and dimension checks come from the public allocator; success
of the unchecked recursive allocator is not used as a substitute for them. -/
namespace Sem.Tv
open Ir

theorem foldlM_invariant {α β : Type} (xs : List α) (f : β → α → Option β)
    (P : β → Prop) (step : ∀ before a after, P before → f before a = some after → P after)
    (before after : β) (initial : P before) (hr : xs.foldlM f before = some after) : P after := by
  induction xs generalizing before with
  | nil => exact (Option.some.inj hr) ▸ initial
  | cons a rest ih =>
    rw [List.foldlM_cons] at hr
    cases hs : f before a with
    | none => simp [hs] at hr
    | some mid =>
      exact ih mid (step before a mid initial hs)
        (by simpa only [hs,Bind.bind,Option.bind] using hr)

theorem primitiveArray_typed (doc : Doc) (h : Heap) (elem : Ty) (n : JInt) (a : Arr)
    (ha : primitiveArray elem n = some a) : ObjectTyped doc h (.arr elem a) := by
  cases elem <;> simp only [primitiveArray] at ha
  all_goals try { cases ha }
  all_goals
    obtain ⟨xs,_,he⟩ := Option.map_eq_some_iff.mp ha
    cases he
    exact ⟨rfl,by intro v hv; obtain ⟨x,_,rfl⟩ := List.mem_map.mp hv; rfl⟩

theorem ty_beq_self (ty : Ty) : (ty == ty) = true := by
  induction ty with
  | arr elem ih => exact ih
  | cls name | other name => exact beq_self_eq_true name
  | _ => rfl

theorem arrayShape_tail (elem leaf : Ty) (dims : Nat) (n : JInt) (rest : List JInt)
    (hs : (Ty.arr elem).arrayShape = some (leaf,dims))
    (hd : dims = (n :: rest).length) (hne : rest ≠ []) :
    ∃ child count, elem = .arr child ∧ elem.arrayShape = some (leaf,count) ∧ count = rest.length := by
  cases elem <;> simp only [Ty.arrayShape] at hs
  all_goals try { cases hs }
  all_goals try {
    have eq : 1 = dims := (Prod.mk.inj (Option.some.inj hs)).2
    have zero : rest.length = 0 := by simp only [List.length_cons] at hd; omega
    exact False.elim (hne (by simpa using zero)) }
  case arr child =>
    change ((Ty.arr child).arrayShape.bind fun p => some (p.1,p.2+1)) = some (leaf,dims) at hs
    cases inner : (Ty.arr child).arrayShape with
    | none => simp [inner] at hs
    | some pair =>
      obtain ⟨innerLeaf,count⟩ := pair
      have he : innerLeaf = leaf ∧ count + 1 = dims := by
        exact Prod.mk.inj (Option.some.inj (by simpa only [inner,Option.bind_some] using hs))
      exact ⟨child,count,rfl,by rw [he.1],by simp only [List.length_cons] at hd; omega⟩

/-- The recursive allocator preserves heap typing when the descriptor's full
dimension count is retained, even if no child is allocated. -/
theorem allocDims_typed (doc : Doc) (ty leaf : Ty) (dims : Nat) (ns : List JInt)
    (h h' : Heap) (fresh : Nat) (ht : h.typed doc)
    (hs : ty.arrayShape = some (leaf,dims)) (hd : dims = ns.length)
    (ha : allocDims ty ns h = some (h',fresh)) :
    h'.typed doc ∧ accepts doc h' ty (.ref (some fresh)) = true := by
  induction ns generalizing ty dims h h' fresh with
  | nil => cases ty <;> simp [allocDims] at ha
  | cons n rest ih =>
    cases ty <;> try { simp only [allocDims] at ha; cases ha }
    case arr elem =>
      cases rest with
      | nil =>
        change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',fresh) at ha
        cases hp : primitiveArray elem n with
        | none => simp [hp] at ha
        | some a =>
          have last : h.alloc (.arr elem a) = some (h',fresh) := by
            simpa only [hp,Bind.bind,Option.bind] using ha
          have typed := primitiveArray_typed doc h' elem n a hp
          refine ⟨typed_alloc doc h h' (.arr elem a) fresh ht last typed,?_⟩
          simp [accepts,hs,heap_alloc_get h h' (.arr elem a) fresh last,typed.1,ty_beq_self]
      | cons next tail =>
        obtain ⟨child,count,helem,hchild,hcount⟩ :=
          arrayShape_tail elem leaf dims n (next :: tail) hs hd (by simp)
        let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
          fun acc _ => do
            let (heap,id) ← allocDims elem (next :: tail) acc.1
            return (heap,some id :: acc.2)
        let P : Heap × List (Option Nat) → Prop := fun acc =>
          acc.1.typed doc ∧ ∀ r ∈ acc.2, accepts doc acc.1 elem (.ref r) = true
        change (do
          let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
          let refs := refs.reverse
          if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) =
            some (h',fresh) at ha
        cases folded : (List.replicate n.toNat ()).foldlM step (h,[]) with
        | none => simp only [folded,Bind.bind,Option.bind] at ha; cases ha
        | some pair =>
          obtain ⟨mid,refs⟩ := pair
          have invariant : P (mid,refs) := by
            apply foldlM_invariant (List.replicate n.toNat ()) step P _ (h,[]) (mid,refs)
              ⟨ht,by simp⟩ folded
            intro before u after hb hr
            cases childRun : allocDims elem (next :: tail) before.1 with
            | none => simp only [step,childRun,Bind.bind,Option.bind] at hr; cases hr
            | some childPair =>
              obtain ⟨childHeap,childId⟩ := childPair
              have eq : (childHeap,some childId :: before.2) = after := by
                simpa only [step,childRun,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using hr
              subst after
              have checked := ih elem count before.1 childHeap childId hb.1 hchild hcount childRun
              refine ⟨checked.1,?_⟩
              intro r hm
              rcases List.mem_cons.mp hm with rfl | hm
              · exact checked.2
              · exact accepts_of_tags doc before.1 childHeap elem (.ref r)
                  (allocDims_extension elem (next :: tail) before.1 childHeap childId childRun).tags (hb.2 r hm)
          simp only [folded,Bind.bind,Option.bind] at ha
          split at ha
          · rename_i bound
            have typed : ObjectTyped doc h' (.arr elem (.refs ⟨refs.reverse,bound⟩)) := by
              refine ⟨by rw [helem]; rfl,?_⟩
              intro v hv
              obtain ⟨r,hm,rfl⟩ := List.mem_map.mp hv
              exact accepts_of_tags doc mid h' elem (.ref r)
                (alloc_tags mid h' _ fresh ha) (invariant.2 r (List.mem_reverse.mp hm))
            refine ⟨typed_alloc doc mid h' _ fresh invariant.1 ha typed,?_⟩
            simp [accepts,hs,heap_alloc_get mid h' _ fresh ha,typed.1,ty_beq_self]
          · cases ha

theorem allocArray_typed (doc : Doc) (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ht : h.typed doc) (ha : allocArray ty ns h = some (h',fresh)) :
    h'.typed doc ∧ accepts doc h' ty (.ref (some fresh)) = true := by
  obtain ⟨leaf,dims,hs,hd,_⟩ := allocArray_checks ty ns h h' fresh ha
  exact allocDims_typed doc ty leaf dims ns h h' fresh ht hs hd
    (allocArray_dims ty ns h h' fresh ha)

theorem HeapState.allocArray_frame {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (ty : Ty) (ns : List JInt) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) : HeapState doc id entry receiver h' st roots :=
  state.extend (allocArray_extension ty ns h h' fresh ha)
    (allocArray_typed doc ty ns h h' fresh state.typed ha).1

end Sem.Tv
