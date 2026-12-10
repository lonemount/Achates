import AchatesProof.Tv.Heap

/-! The array row of the abstraction (design m12-t1 §6). Element abstraction
is a premise: for nested arrays it is supplied recursively, never inferred
from disjointness alone. -/
namespace Sem.Tv
open Ir

theorem arrayAt_local (s : St) (name : String) (n : Nat) (elem : Ty) (a : Arr)
    (hl : lookup s.locals name = some (.ref (some n)))
    (ho : s.heap.get n = some (.arr elem a))
    (ht : a.typeOk elem = true) (hs : (Ty.arr elem).arrayShape.isSome = true) :
    arrayAt s (.local name) = some (n,elem,a) := by
  simp [arrayAt, hl, ho, ht, hs]

/-- Heap loads remain whole assignments; they are not licensed as pure
subexpressions by these rules (IR §3.2's whole-value restriction). -/
theorem read_elem_scalar (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a : Arr) (i : JInt) (v : Val)
    (ha : arrayAt s p = some (n,elem,a)) (hi : evalE doc s e = some (.int i))
    (hl : a.load i = some v) (ht : ∀ t, elem ≠ .arr t) :
    readPlace doc s (.elem p e) = some v := by
  simp only [readPlace, ha, hi]
  cases elem <;> simp_all

theorem read_elem_ref (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a : Arr) (i : JInt) (v : Val)
    (ha : arrayAt s p = some (n,.arr elem,a)) (hi : evalE doc s e = some (.int i))
    (hl : a.load i = some v) (ht : accepts doc s.heap (.arr elem) v = true) :
    readPlace doc s (.elem p e) = some v := by
  simp only [readPlace, ha, hi]
  change (do let v ← a.load i; if accepts doc s.heap (.arr elem) v then some v else none) = _
  simp [hl, ht]

theorem store_elem_scalar (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a a' : Arr) (i : JInt) (v : Val)
    (ha : arrayAt s p = some (n,elem,a)) (hi : evalE doc s e = some (.int i))
    (hw : a.store i v = some a') (ht : ∀ t, elem ≠ .arr t) :
    storePlace doc s (.elem p e) v = some {s with heap := s.heap.set n (.arr elem a')} := by
  simp only [storePlace, ha, hi]
  cases elem <;> simp_all

theorem store_elem_ref (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a a' : Arr) (i : JInt) (v : Val)
    (ha : arrayAt s p = some (n,.arr elem,a)) (hi : evalE doc s e = some (.int i))
    (hw : a.store i v = some a') (ht : accepts doc s.heap (.arr elem) v = true) :
    storePlace doc s (.elem p e) v =
      some {s with heap := s.heap.set n (.arr (.arr elem) a')} := by
  simp only [storePlace, ha, hi]
  change (do
    if !(accepts doc s.heap (.arr elem) v) then none else do
      let a ← a.store i v
      return {s with heap := s.heap.set n (.arr (.arr elem) a)}) = _
  simp [ht, hw]

theorem expr_alen (doc : Doc) (s : St) (p : Place) (n : Nat) (elem : Ty) (a : Arr) (len : JInt)
    (ha : arrayAt s p = some (n,elem,a)) (hl : a.length = .ok len) :
    evalE doc s (.alen p) = some (.int len) := by
  simp only [evalE, ha]
  change (pureValue a.length).map Val.int = _
  rw [hl]
  rfl

theorem abs_array {α : Type} [Abs α] (doc : Doc) (h : Heap) (n : Nat)
    (elem : Ty) (a : Arr) (xs : JArray α)
    (ho : h.get n = some (.arr elem a))
    (hc : carrierMatches elem (Abs.descr (α := α)).ty = true)
    (ht : a.typeOk elem = true)
    (hx : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val) :
    Abs.abs (α := JArrayRef α) doc h (.ref (some n)) = some (some xs) := by
  simp only [Abs.abs, ho]
  simp [hc, ht, hx, xs.property]

/-- Invert the library row without replacing its raw identity by a model
value. Nested rows retain their pointwise abstraction as a separate fact. -/
theorem abs_array_inv {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : JArrayRef α)
    (ha : Abs.abs (α := JArrayRef α) doc h v = some model) :
    ∃ n elem a xs, v = .ref (some n) ∧ h.get n = some (.arr elem a) ∧
      carrierMatches elem (Abs.descr (α := α)).ty = true ∧ a.typeOk elem = true ∧
      a.values.mapM (Abs.abs (α := α) doc h) = some xs.val ∧ model = some xs := by
  cases v <;> try cases ha
  case ref r =>
    cases r with
    | none => cases ha
    | some n =>
      cases ho : h.get n with
      | none => simp only [Abs.abs, ho] at ha; cases ha
      | some obj =>
        cases obj with
        | obj cls fields => simp only [Abs.abs, ho] at ha; cases ha
        | arr elem a =>
          simp only [Abs.abs, ho] at ha
          dsimp only [Bind.bind, Option.bind] at ha
          split at ha
          · cases ha
          · rename_i hc
            cases hx : a.values.mapM (Abs.abs (α := α) doc h) with
            | none => simp only [hx] at ha; cases ha
            | some xs =>
              simp only [hx] at ha
              split at ha
              · rename_i bound
                have he := Option.some.inj ha
                have cond : carrierMatches elem (Abs.descr (α := α)).ty = true ∧ a.typeOk elem = true := by
                  simpa using hc
                exact ⟨n,elem,a,⟨xs,bound⟩,rfl,ho,cond.1,cond.2,hx,he.symm⟩
              · cases ha

/-- Successful element abstractions determine the model list in index order.
This congruence does not assume any law about an arbitrary `Abs` instance. -/
theorem mapM_abs_congr {α : Type} [Abs α] (doc : Doc) (h h' : Heap) (vs : List Val)
    (hf : ∀ v ∈ vs, Abs.abs (α := α) doc h' v = Abs.abs doc h v) :
    vs.mapM (Abs.abs (α := α) doc h') = vs.mapM (Abs.abs doc h) := by
  induction vs with
  | nil => rfl
  | cons v rest ih =>
    rw [List.mapM_cons, List.mapM_cons, hf v (by simp)]
    rw [ih (by intro x hx; exact hf x (by simp [hx]))]

theorem abs_array_frame {α : Type} [Abs α] (doc : Doc) (h h' : Heap) (n : Nat)
    (hf : h'.get n = h.get n)
    (he : ∀ elem a, h.get n = some (.arr elem a) →
      ∀ v ∈ a.values, Abs.abs (α := α) doc h' v = Abs.abs doc h v) :
    Abs.abs (α := JArrayRef α) doc h' (.ref (some n)) = Abs.abs doc h (.ref (some n)) := by
  simp only [Abs.abs, hf]
  cases ho : h.get n with
  | none => rfl
  | some obj =>
    cases obj with
    | obj cls fs => rfl
    | arr elem a =>
      have hm := mapM_abs_congr (α := α) doc h h' a.values (he elem a ho)
      dsimp only [Bind.bind, Option.bind]
      rw [hm]

/-- Fixed primitive rows, including the S/C carrier alias, have no heap reads. -/
theorem abs_iarray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray JInt)
    (ho : h.get n = some (.arr .I (.i xs))) :
    Abs.abs (α := JArrayRef JInt) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .I (.i xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem abs_jarray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray JLong)
    (ho : h.get n = some (.arr .J (.j xs))) :
    Abs.abs (α := JArrayRef JLong) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .J (.j xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem abs_zarray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray Bool)
    (ho : h.get n = some (.arr .Z (.z xs))) :
    Abs.abs (α := JArrayRef Bool) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .Z (.z xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem abs_barray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray JByte)
    (ho : h.get n = some (.arr .B (.b xs))) :
    Abs.abs (α := JArrayRef JByte) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .B (.b xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem abs_sarray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray JShort)
    (ho : h.get n = some (.arr .S (.s xs))) :
    Abs.abs (α := JArrayRef JShort) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .S (.s xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem abs_carray (doc : Doc) (h : Heap) (n : Nat) (xs : JArray JChar)
    (ho : h.get n = some (.arr .C (.c xs))) :
    Abs.abs (α := JArrayRef JChar) doc h (.ref (some n)) = some (some xs) := by
  apply abs_array doc h n .C (.c xs) xs ho rfl rfl
  simp only [Arr.values, List.mapM_map, Abs.abs, Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

end Sem.Tv
