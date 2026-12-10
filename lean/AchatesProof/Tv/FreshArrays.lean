import AchatesProof.Tv.NestedTyping

/-! A fresh array region is separate from the entry heap. Its new edges
point to lower fresh identities, and each target has at most one incoming
slot in that region. Old objects may share arbitrarily: these properties
are restricted to newly allocated sources. -/
namespace Sem.Tv
open Ir

def ArrayReady : Obj → Prop
  | .arr _ (.refs xs) => ∀ r ∈ xs.val, r ≠ none
  | .arr _ _ => True
  | .obj _ _ => False

structure FreshArrays (before after : Heap) : Prop where
  extension : HeapExtension before after
  rows : ∀ n obj, before.get n = none → after.get n = some obj → ArrayReady obj
  closed : ∀ a s b, before.get a = none → Edge after a s b → before.get b = none
  descending : ∀ a s b, before.get a = none → Edge after a s b → b < a
  unique : ∀ a b x s t, before.get a = none → before.get b = none →
    Edge after a s x → Edge after b t x → a = b ∧ s = t

theorem freshArrays_refl (h : Heap) : FreshArrays h h := by
  have absent : ∀ a s b, h.get a = none → ¬ Edge h a s b := by
    intro a s b hn he
    cases s <;> simp [Edge,hn] at he
  refine ⟨heapExtension_refl h,?_,?_,?_,?_⟩
  · intro n obj hn ho
    rw [hn] at ho
    cases ho
  · intro a s b hn he
    exact False.elim (absent a s b hn he)
  · intro a s b hn he
    exact False.elim (absent a s b hn he)
  · intro a b x s t hn _ he _
    exact False.elim (absent a s x hn he)

theorem edge_source_stored (h : Heap) (a b : Nat) (s : Slot) (he : Edge h a s b) :
    ∃ obj, h.get a = some obj := by
  cases ho : h.get a with
  | some obj => exact ⟨obj,rfl⟩
  | none => cases s <;> simp [Edge,ho] at he

theorem HeapExtension.edge {h h' : Heap} (ext : HeapExtension h h') (a b : Nat) (s : Slot)
    (obj : Obj) (ho : h.get a = some obj) : Edge h' a s b ↔ Edge h a s b :=
  edge_of_get_eq h h' a b s ((ext a obj ho).trans ho.symm)

theorem FreshArrays.trans {doc : Doc} {a b c : Heap} (left : FreshArrays a b)
    (right : FreshArrays b c) (typed : b.typed doc) : FreshArrays a c := by
  have fresh : ∀ n, b.get n = none → a.get n = none := by
    intro n hn
    cases ho : a.get n with
    | none => rfl
    | some obj => rw [left.extension n obj ho] at hn; cases hn
  have oldEdge : ∀ n obj s x, b.get n = some obj → Edge c n s x → Edge b n s x :=
    fun n obj s x ho he => (right.extension.edge n x s obj ho).mp he
  refine ⟨left.extension.trans right.extension,?_,?_,?_,?_⟩
  · intro n obj hn ho
    cases mid : b.get n with
    | none => exact right.rows n obj mid ho
    | some old =>
      have eq : old = obj := Option.some.inj ((right.extension n old mid).symm.trans ho)
      subst old
      exact left.rows n obj hn mid
  · intro n s x hn he
    cases mid : b.get n with
    | none => exact fresh x (right.closed n s x mid he)
    | some obj => exact left.closed n s x hn (oldEdge n obj s x mid he)
  · intro n s x hn he
    cases mid : b.get n with
    | none => exact right.descending n s x mid he
    | some obj => exact left.descending n s x hn (oldEdge n obj s x mid he)
  · intro n m x s t hn hm hnx hmx
    cases ns : b.get n with
    | none =>
      cases ms : b.get m with
      | none => exact right.unique n m x s t ns ms hnx hmx
      | some obj =>
        obtain ⟨target,ho⟩ := typed_edge_stored doc b m x t typed (oldEdge m obj t x ms hmx)
        rw [right.closed n s x ns hnx] at ho
        cases ho
    | some obj =>
      cases ms : b.get m with
      | none =>
        obtain ⟨target,ho⟩ := typed_edge_stored doc b n x s typed (oldEdge n obj s x ns hnx)
        rw [right.closed m t x ms hmx] at ho
        cases ho
      | some obj' =>
        exact left.unique n m x s t hn hm
          (oldEdge n obj s x ns hnx) (oldEdge m obj' t x ms hmx)

/-- An unattached earlier child remains unattached across the allocation of
a disjoint sibling region. The statement is about identities, not values. -/
theorem FreshArrays.free_frame {base h h' : Heap}
    (right : FreshArrays h h')
    (root : Nat) (obj : Obj) (ho : h.get root = some obj)
    (free : ∀ a s, base.get a = none → ¬ Edge h a s root) :
    ∀ a s, base.get a = none → ¬ Edge h' a s root := by
  intro a s hn he
  cases src : h.get a with
  | none => rw [right.closed a s root src he] at ho; cases ho
  | some source => exact free a s hn ((right.extension.edge a root s source src).mp he)

theorem FreshArrays.reachable {base h : Heap} (region : FreshArrays base h)
    (root : Nat) (fresh : base.get root = none) (n : Nat)
    (hr : reach h (.ref (some root)) n) : base.get n = none ∧ n ≤ root := by
  induction hr with
  | refl => exact ⟨fresh,Nat.le_refl _⟩
  | @step a b prior slot edge ih =>
    exact ⟨region.closed a slot b ih.1 edge,
      Nat.le_trans (Nat.le_of_lt (region.descending a slot b ih.1 edge)) ih.2⟩

theorem FreshArrays.tree {base h : Heap} (region : FreshArrays base h) (doc : Doc)
    (root : Nat) (fresh : base.get root = none) : Tree doc h (.ref (some root)) := by
  constructor
  · intro a b x s t ha hb _ he hf
    exact region.unique a b x s t (region.reachable root fresh a ha.1).1
      (region.reachable root fresh b hb.1).1 he hf
  · intro a s n hv ha he
    have eq : root = n := Option.some.inj (Val.ref.inj hv)
    subst n
    have bound := region.reachable root fresh a ha.1
    have smaller := region.descending a s root bound.1 he
    omega

theorem FreshArrays.ready {base h : Heap} (region : FreshArrays base h) (doc : Doc)
    (root : Nat) (fresh : base.get root = none) : RootReady doc h ⟨.ref (some root),false,false⟩ := by
  refine ⟨Or.inr (by intro he; cases he),?_⟩
  intro n hn
  have absent := (region.reachable root fresh n hn).1
  cases ho : h.get n with
  | none => trivial
  | some obj =>
    have row := region.rows n obj absent ho
    cases obj with
    | arr elem a => cases a <;> exact row
    | obj cls fs => exact False.elim row

theorem heap_alloc_identity (h h' : Heap) (obj : Obj) (root : Nat)
    (ha : h.alloc obj = some (h',root)) : root = h.next ∧ h'.next = root + 1 := by
  simp only [Heap.alloc] at ha
  split at ha
  · cases ha
  · cases ha; exact ⟨rfl,rfl⟩

theorem heap_alloc_new (h h' : Heap) (obj : Obj) (root n : Nat) (stored : Obj)
    (ha : h.alloc obj = some (h',root)) (hn : h.get n = none)
    (ho : h'.get n = some stored) : n = root ∧ stored = obj := by
  by_cases eq : n = root
  · subst n
    exact ⟨rfl,(Option.some.inj (ho.symm.trans (heap_alloc_get h h' obj root ha)))⟩
  · rw [heap_alloc_frame h h' obj root ha n eq,hn] at ho
    cases ho

theorem FreshArrays.root_free {doc : Doc} {base h : Heap} (region : FreshArrays base h)
    (initial : base.typed doc) (typed : h.typed doc) (root : Nat)
    (fresh : base.get root = none) (last : h.next = root + 1) :
    ∀ a s, ¬ Edge h a s root := by
  intro a s he
  obtain ⟨obj,ho⟩ := edge_source_stored h a root s he
  cases old : base.get a with
  | none =>
    have smaller := region.descending a s root old he
    have bound := (typed_get doc h a obj typed ho).1
    omega
  | some source =>
    have prior := (region.extension.edge a root s source old).mp he
    obtain ⟨target,stored⟩ := typed_edge_stored doc base a root s initial prior
    rw [fresh] at stored
    cases stored

theorem FreshArrays.alloc_leaf (h h' : Heap) (obj : Obj) (root : Nat)
    (ha : h.alloc obj = some (h',root)) (row : ArrayReady obj) (leaf : LeafObject obj) :
    FreshArrays h h' := by
  have noEdge : ∀ a s b, h.get a = none → ¬ Edge h' a s b := by
    intro a s b hn he
    obtain ⟨stored,ho⟩ := edge_source_stored h' a b s he
    obtain ⟨eqn,eqo⟩ := heap_alloc_new h h' obj root a stored ha hn ho
    subst a
    subst stored
    exact leaf_no_edge h' root b obj s (heap_alloc_get h h' obj root ha) leaf he
  refine ⟨heapExtension_alloc h h' obj root ha,?_,?_,?_,?_⟩
  · intro n stored hn ho
    obtain ⟨_,rfl⟩ := heap_alloc_new h h' obj root n stored ha hn ho
    exact row
  · intro a s b hn he
    exact False.elim (noEdge a s b hn he)
  · intro a s b hn he
    exact False.elim (noEdge a s b hn he)
  · intro a b x s t hn _ he _
    exact False.elim (noEdge a s x hn he)

/-- Attach the distinct, still-unattached children in index order. This
consumes their separate root occurrences; it does not copy their identities. -/
theorem FreshArrays.alloc_refs {doc : Doc} {base h h' : Heap} (region : FreshArrays base h)
    (typed : h.typed doc) (elem : Ty) (refs : JArray (Option Nat)) (root : Nat)
    (ha : h.alloc (.arr elem (.refs refs)) = some (h',root)) (distinct : refs.val.Nodup)
    (children : ∀ r ∈ refs.val, ∃ n obj, r = some n ∧ base.get n = none ∧ h.get n = some obj ∧
      ∀ a s, base.get a = none → ¬ Edge h a s n) : FreshArrays base h' := by
  have ext := heapExtension_alloc h h' (.arr elem (.refs refs)) root ha
  have rootFresh : base.get root = none := by
    cases old : base.get root with
    | none => rfl
    | some obj =>
      have stored := region.extension root obj old
      rw [heap_alloc_fresh h h' _ root ha] at stored
      cases stored
  have rootEdge : ∀ s b, Edge h' root s b → ∃ i, s = .elem i ∧ refs.val[i]? = some (some b) := by
    intro s b he
    cases s with
    | field key => simp [Edge,heap_alloc_get h h' _ root ha] at he
    | elem i => exact ⟨i,rfl,by simpa only [Edge,heap_alloc_get h h' _ root ha] using he⟩
  have child : ∀ s b, Edge h' root s b → base.get b = none ∧
      (∃ obj, h.get b = some obj) ∧ ∀ a t, base.get a = none → ¬ Edge h a t b := by
    intro s b he
    obtain ⟨i,_,hi⟩ := rootEdge s b he
    obtain ⟨n,obj,eq,hn,ho,free⟩ := children (some b) (List.mem_of_getElem? hi)
    cases eq
    exact ⟨hn,⟨obj,ho⟩,free⟩
  have prior : ∀ a s b, a ≠ root → (Edge h' a s b ↔ Edge h a s b) := by
    intro a s b hn
    exact edge_of_get_eq h h' a b s (heap_alloc_frame h h' _ root ha a hn)
  refine ⟨region.extension.trans ext,?_,?_,?_,?_⟩
  · intro n obj hn ho
    by_cases eq : n = root
    · subst n
      have eq : obj = .arr elem (.refs refs) := Option.some.inj (ho.symm.trans (heap_alloc_get h h' _ root ha))
      subst obj
      intro r hr eq
      obtain ⟨n,obj,hn,_,_,_⟩ := children r hr
      rw [eq] at hn
      cases hn
    · exact region.rows n obj hn ((heap_alloc_frame h h' _ root ha n eq).symm.trans ho)
  · intro a s b hn he
    by_cases eq : a = root
    · subst a; exact (child s b he).1
    · exact region.closed a s b hn ((prior a s b eq).mp he)
  · intro a s b hn he
    by_cases eq : a = root
    · subst a
      obtain ⟨obj,ho⟩ := (child s b he).2.1
      have bound := (typed_get doc h b obj typed ho).1
      rw [(heap_alloc_identity h h' _ root ha).1]
      exact bound
    · exact region.descending a s b hn ((prior a s b eq).mp he)
  · intro a b x s t hn hm has hbt
    by_cases ea : a = root
    · subst a
      by_cases eb : b = root
      · subst b
        obtain ⟨i,rfl,hi⟩ := rootEdge s x has
        obtain ⟨j,rfl,hj⟩ := rootEdge t x hbt
        have eq : i = j := distinct.eq_of_getElem?_eq (List.getElem?_eq_some_iff.mp hi).1 (hi.trans hj.symm)
        exact ⟨rfl,congrArg Slot.elem eq⟩
      · exact False.elim ((child s x has).2.2 b t hm ((prior b t x eb).mp hbt))
    · by_cases eb : b = root
      · subst b
        exact False.elim ((child t x hbt).2.2 a s hn ((prior a s x ea).mp has))
      · exact region.unique a b x s t hn hm ((prior a s x ea).mp has) ((prior b t x eb).mp hbt)

end Sem.Tv
