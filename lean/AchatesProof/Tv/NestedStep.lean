import AchatesProof.Tv.AllocationStep
import AchatesProof.Tv.NestedAbs
import AchatesProof.Tv.ArrayView

/-! Checked multidimensional allocation. Existence is proved from the typed
heap and every count, independently of the successful-allocation frame and
abstraction laws. In particular a zero outer count does not waive an inner
sign check. -/
namespace Sem.Tv
open Ir

theorem foldlM_exists {α β : Type} (xs : List α) (f : β → α → Option β)
    (P : β → Prop) (step : ∀ b, P b → ∀ a, ∃ c, f b a = some c ∧ P c)
    (b : β) (initial : P b) : ∃ c, xs.foldlM f b = some c ∧ P c := by
  induction xs generalizing b with
  | nil => exact ⟨b,rfl,initial⟩
  | cons a xs ih =>
    obtain ⟨mid,head,valid⟩ := step b initial a
    obtain ⟨last,tail,valid⟩ := ih mid valid
    exact ⟨last,by simp only [List.foldlM_cons,head,Bind.bind,Option.bind,tail],valid⟩

theorem arrayShape_positive (ty leaf : Ty) (dims : Nat)
    (shape : ty.arrayShape = some (leaf,dims)) : 0 < dims := by
  cases ty <;> try { cases shape }
  case arr elem =>
    cases elem <;> try { cases shape; decide } <;> try { simp only [Ty.arrayShape] at shape; cases shape }
    case arr child =>
      change ((Ty.arr child).arrayShape.bind fun p => some (p.1,p.2+1)) = _ at shape
      cases hs : (Ty.arr child).arrayShape with
      | none => simp only [hs,Option.bind_none] at shape; cases shape
      | some pair =>
        have eq := (Prod.mk.inj (Option.some.inj (by
          simpa only [hs,Option.bind_some] using shape))).2
        omega

theorem arrayShape_one (elem leaf : Ty)
    (shape : (Ty.arr elem).arrayShape = some (leaf,1)) :
    (Ty.arr elem).arrayShape = some (elem,1) := by
  cases elem <;> try rfl <;> try { simp only [Ty.arrayShape] at shape; cases shape }
  case V => cases shape
  case cls => cases shape
  case other => cases shape
  case arr child =>
    change ((Ty.arr child).arrayShape.bind fun p => some (p.1,p.2+1)) = _ at shape
    cases hs : (Ty.arr child).arrayShape with
    | none => simp only [hs,Option.bind_none] at shape; cases shape
    | some pair =>
      have eq : pair.2 + 1 = 1 := (Prod.mk.inj (Option.some.inj (by
        simpa only [hs,Option.bind_some] using shape))).2
      have positive := arrayShape_positive (Ty.arr child) pair.1 pair.2 hs
      omega

theorem primitiveArray_exists (elem : Ty) (n : JInt)
    (shape : (Ty.arr elem).arrayShape = some (elem,1))
    (checked : Java.checkNewsize n = .ok ()) : ∃ a, primitiveArray elem n = some a := by
  cases elem
  case I => exact ⟨_,(checked_newarray_i n checked).2⟩
  case Z => exact ⟨_,(checked_newarray_z n checked).2⟩
  case B => exact ⟨_,(checked_newarray_b n checked).2⟩
  case S => exact ⟨_,(checked_newarray_s n checked).2⟩
  case C => exact ⟨_,(checked_newarray_c n checked).2⟩
  case J => exact ⟨_,(checked_newarray_j n checked).2⟩
  all_goals try { cases shape }
  case arr child =>
    change ((Ty.arr child).arrayShape.bind fun p => some (p.1,p.2+1)) = _ at shape
    cases hs : (Ty.arr child).arrayShape with
    | none => simp only [hs,Option.bind_none] at shape; cases shape
    | some pair =>
      have eq : pair.2 + 1 = 1 := (Prod.mk.inj (Option.some.inj (by
        simpa only [hs,Option.bind_some] using shape))).2
      have positive := arrayShape_positive (Ty.arr child) pair.1 pair.2 hs
      omega

/-- No finite well-typed heap runs out of identities. The fold allocates
children in order, and its length proof is about their actual occurrences. -/
theorem allocDims_exists (doc : Doc) (ty leaf : Ty) (dims : Nat) (ns : List JInt)
    (h : Heap) (typed : h.typed doc) (shape : ty.arrayShape = some (leaf,dims))
    (length : dims = ns.length) (checked : ∀ n ∈ ns, Java.checkNewsize n = .ok ()) :
    ∃ h' root, allocDims ty ns h = some (h',root) := by
  induction ns generalizing ty dims h with
  | nil => have positive := arrayShape_positive ty leaf dims shape; simp only [List.length_nil] at length; omega
  | cons n rest ih =>
    obtain ⟨elem,rfl⟩ := arrayShape_is_arr ty leaf dims shape
    have count := checked n (by simp)
    cases rest with
    | nil =>
      have scalar := arrayShape_one elem leaf (by simpa only [length,List.length_singleton] using shape)
      obtain ⟨a,primitive⟩ := primitiveArray_exists elem n scalar count
      refine ⟨allocationHeap h (.arr elem a),h.next,?_⟩
      change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = _
      rw [primitive]
      exact typed_alloc_success doc h _ typed
    | cons next tail =>
      obtain ⟨_,childDims,_,childShape,childLength⟩ :=
        arrayShape_tail elem leaf dims n (next :: tail) shape length (by simp)
      let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
        fun acc _ => do
          let (heap,id) ← allocDims elem (next :: tail) acc.1
          return (heap,some id :: acc.2)
      have total : ∀ b : Heap × List (Option Nat), b.1.typed doc → ∀ u,
          ∃ c, step b u = some c ∧ c.1.typed doc := by
        intro b valid u
        obtain ⟨heap,id,allocation⟩ := ih elem childDims b.1 valid childShape childLength
          (fun x member => checked x (by simp [member]))
        refine ⟨(heap,some id :: b.2),by simp only [step,allocation,Bind.bind,Option.bind]; rfl,?_⟩
        exact (allocDims_typed doc elem leaf childDims _ b.1 heap id valid childShape childLength allocation).1
      obtain ⟨⟨mid,refs⟩,folded,valid⟩ := foldlM_exists (List.replicate n.toNat ()) step
        (fun b => b.1.typed doc) total (h,[]) typed
      have size : refs.length = n.toNat := by
        have result := foldlM_measure (List.replicate n.toNat ()) step (fun b => b.2.length)
          (by
            intro before u after run
            cases child : allocDims elem (next :: tail) before.1 with
            | none => simp only [step,child,Bind.bind,Option.bind] at run; cases run
            | some pair =>
              have eq : (pair.1,some pair.2 :: before.2) = after := by
                simpa only [step,child,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using run
              subst after
              rfl) (h,[]) (mid,refs) folded
        simpa only [List.length_replicate,List.length_nil,Nat.zero_add] using result
      have sign : n.slt 0#32 = false := by
        cases hs : n.slt 0#32 <;> simp_all [Java.checkNewsize_def]
      have bound : refs.reverse.length ≤ 2147483647 := by
        rw [List.length_reverse,size]
        exact (AchatesProof.Array.toNat_le_of_not_slt n sign).2
      refine ⟨allocationHeap mid (.arr elem (.refs ⟨refs.reverse,bound⟩)),mid.next,?_⟩
      change (do
        let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
        let refs := refs.reverse
        if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) = _
      simp only [folded,Bind.bind,Option.bind,dite_eq_left bound]
      exact typed_alloc_success doc mid _ valid

theorem allocArray_exists (doc : Doc) (ty leaf : Ty) (ns : List JInt)
    (h : Heap) (typed : h.typed doc) (shape : ty.arrayShape = some (leaf,ns.length))
    (checked : ∀ n ∈ ns, Java.checkNewsize n = .ok ()) :
    ∃ h' root, allocArray ty ns h = some (h',root) := by
  obtain ⟨h',root,allocated⟩ := allocDims_exists doc ty leaf ns.length ns h typed shape rfl checked
  have signs : (ns.all fun n => (pureValue (Java.checkNewsize n)).isSome) = true := by
    apply List.all_eq_true.mpr
    intro n member
    rw [checked n member]
    rfl
  exact ⟨h',root,by simpa only [allocArray,shape,Bind.bind,Option.bind,beq_self_eq_true,
    bne_self_eq_false,signs,Bool.not_true,Bool.or_self,Bool.false_eq_true,↓reduceIte] using allocated⟩

theorem multianewarray_assign (doc : Doc) (s : St) (ty : Ty)
    (es : List Ir.Expr) (ns : List JInt) (h' : Heap) (root : Nat)
    (enough : 2 ≤ es.length) (counts : evalArgs doc s es = some (ns.map Val.int))
    (allocated : allocArray ty ns s.heap = some (h',root)) :
    evalAssign doc s (.multianewarray ty es) =
      some ({s with heap := h'},.ref (some root)) := by
  simp only [evalAssign,Nat.not_lt.mpr enough,↓reduceIte,counts,Bind.bind,Option.bind]
  simp only [List.mapM_map,Function.comp_def]
  have ints : (ns.mapM fun n => (some n : Option JInt)) = some ns := by
    exact (List.mapM_pure (m := Option) (f := id)).trans (by rw [List.map_id]; rfl)
  rw [ints]
  dsimp only
  rw [allocated]
  rfl

theorem checked_sizes_signs (ns : List JInt)
    (checked : ∀ n ∈ ns, Java.checkNewsize n = .ok ()) :
    (ns.any fun n => n.slt 0#32) = false := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    have sign : n.slt 0#32 = false := by
      have count := checked n (by simp)
      cases hs : n.slt 0#32 <;> simp_all [Java.checkNewsize_def]
    simp only [List.any_cons,sign,ih (fun x member => checked x (by simp [member])),Bool.or_self]

theorem checked_sizes_nil : ∀ n ∈ ([] : List JInt), Java.checkNewsize n = .ok () := by
  intro n member
  cases member

theorem checked_sizes_cons (n : JInt) (ns : List JInt)
    (head : Java.checkNewsize n = .ok ())
    (tail : ∀ x ∈ ns, Java.checkNewsize x = .ok ()) :
    ∀ x ∈ n :: ns, Java.checkNewsize x = .ok () := by
  intro x member
  rcases List.mem_cons.mp member with rfl | member
  · exact head
  · exact tail x member

/-- A descriptor-indexed row uses only the library abstraction. It describes
the complete fresh subtree, not just its root object. -/
def AllocationRow (α : Type) [Abs α] (doc : Doc) (ty : Ty) (ns : List JInt) (value : α) : Prop :=
  ∀ h h' root, h.typed doc → allocDims ty ns h = some (h',root) →
    Abs.abs doc h' (.ref (some root)) = some value

theorem AllocationRow.congr {α : Type} [Abs α] {doc : Doc} {ty : Ty}
    {ns : List JInt} {a b : α} (row : AllocationRow α doc ty ns a) (same : a = b) :
    AllocationRow α doc ty ns b := same ▸ row

theorem allocationRow_cons {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (elem leaf : Ty) (n : JInt) (ns : List JInt) (value : α)
    (shape : elem.arrayShape = some (leaf,ns.length)) (nonempty : ns ≠ [])
    (carrier : carrierMatches elem (Abs.descr (α := α)).ty = true)
    (child : AllocationRow α doc elem ns value) :
    AllocationRow (JArrayRef α) doc (.arr elem) (n :: ns) (some (JArray.filled n.toNat value)) := by
  intro h h' root typed allocated
  exact allocDims_abs_refs law doc elem leaf ns.length n ns h h' root value typed
    shape rfl nonempty carrier child allocated

theorem allocated_array_view {α : Type} [Abs α] (doc : Doc) (expected : Ty)
    (ns : List JInt) (h h' : Heap) (root : Nat) (model : JArray α)
    (typed : h.typed doc) (allocated : allocArray (.arr expected) ns h = some (h',root))
    (row : AllocationRow (JArrayRef α) doc (.arr expected) ns (some model)) :
    ∃ a, ArrayFacts doc h' (.ref (some root)) (some model) root expected a model := by
  have abstraction := row h h' root typed (allocArray_dims (.arr expected) ns h h' root allocated)
  obtain ⟨n,elem,a,xs,raw,stored,carrier,typeOk,pairwise,modelEq⟩ :=
    abs_array_inv doc h' (.ref (some root)) (some model) abstraction
  have same : n = root := (Option.some.inj (Val.ref.inj raw)).symm
  subst n
  have tag := accepted_array_element doc h' expected elem (.ref (some root)) root a rfl stored
    (allocArray_typed doc (.arr expected) ns h h' root typed allocated).2
  subst elem
  have same : model = xs := Option.some.inj modelEq
  subst xs
  exact ⟨a,rfl,stored,carrier,typeOk,pairwise,rfl⟩

/-- The actual successful allocator result and its storage view, packaged
without exposing the child fold or a choice expression to later reduction. -/
structure NestedAllocated (α : Type) [Abs α] (doc : Doc) (expected : Ty)
    (ns : List JInt) (before : Heap) (model : JArray α) where
  heap : Heap
  root : Nat
  array : Arr
  allocated : allocArray (.arr expected) ns before = some (heap,root)
  view : ArrayFacts doc heap (.ref (some root)) (some model) root expected array model

/-- Opaqueness hides only witness selection. Both the allocator equality and
the full abstraction/storage row remain proved projections of the package.
The allocator is deterministic, so these specifications uniquely constrain
the returned heap and identity. There is no extra assumption or axiom. -/
noncomputable opaque nestedAllocated {α : Type} [Abs α] (doc : Doc) (expected leaf : Ty)
    (ns : List JInt) (before : Heap) (model : JArray α) (typed : before.typed doc)
    (shape : (Ty.arr expected).arrayShape = some (leaf,ns.length))
    (checked : ∀ n ∈ ns, Java.checkNewsize n = .ok ())
    (row : AllocationRow (JArrayRef α) doc (.arr expected) ns (some model)) :
    NestedAllocated α doc expected ns before model := by
  let heaps := allocArray_exists doc (.arr expected) leaf ns before typed shape checked
  let heap := Classical.choose heaps
  let roots := Classical.choose_spec heaps
  let root := Classical.choose roots
  have allocated : allocArray (.arr expected) ns before = some (heap,root) := Classical.choose_spec roots
  let views := allocated_array_view doc expected ns before heap root model typed allocated row
  exact ⟨heap,root,Classical.choose views,allocated,Classical.choose_spec views⟩

theorem allocationRow_i (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef JInt) doc (.arr .I) [n] (some (JArray.filled n.toNat 0#32)) :=
  fun h h' root _ allocated => allocDims_abs_i doc n h h' root allocated

theorem checked_multianewarray_i (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayI n ns = .ok (JArray.allocDims 0#32 n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayI_def,signs,Bool.false_eq_true,↓reduceIte]

theorem allocationRow_j (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef JLong) doc (.arr .J) [n] (some (JArray.filled n.toNat 0#64)) :=
  fun h h' root _ allocated => allocDims_abs_j doc n h h' root allocated

theorem checked_multianewarray_j (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayJ n ns = .ok (JArray.allocDims 0#64 n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayJ_def,signs,Bool.false_eq_true,↓reduceIte]

theorem allocationRow_z (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef Bool) doc (.arr .Z) [n] (some (JArray.filled n.toNat false)) :=
  fun h h' root _ allocated => allocDims_abs_z doc n h h' root allocated

theorem checked_multianewarray_z (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayZ n ns = .ok (JArray.allocDims false n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayZ_def,signs,Bool.false_eq_true,↓reduceIte]

theorem allocationRow_b (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef JByte) doc (.arr .B) [n] (some (JArray.filled n.toNat 0#8)) :=
  fun h h' root _ allocated => allocDims_abs_b doc n h h' root allocated

theorem checked_multianewarray_b (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayB n ns = .ok (JArray.allocDims 0#8 n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayB_def,signs,Bool.false_eq_true,↓reduceIte]

theorem allocationRow_s (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef JShort) doc (.arr .S) [n] (some (JArray.filled n.toNat 0#16)) :=
  fun h h' root _ allocated => allocDims_abs_s doc n h h' root allocated

theorem checked_multianewarray_s (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayS n ns = .ok (JArray.allocDims 0#16 n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayS_def,signs,Bool.false_eq_true,↓reduceIte]

theorem allocationRow_c (doc : Doc) (n : JInt) :
    AllocationRow (JArrayRef JChar) doc (.arr .C) [n] (some (JArray.filled n.toNat 0#16)) :=
  fun h h' root _ allocated => allocDims_abs_c doc n h h' root allocated

theorem checked_multianewarray_c (n : JInt) (ns : List JInt)
    (checked : ∀ x ∈ n :: ns, Java.checkNewsize x = .ok ()) :
    Java.multianewarrayC n ns = .ok (JArray.allocDims 0#16 n ns) := by
  have signs := checked_sizes_signs (n :: ns) checked
  simp only [List.any_cons] at signs
  simp only [Java.multianewarrayC_def,signs,Bool.false_eq_true,↓reduceIte]

end Sem.Tv
