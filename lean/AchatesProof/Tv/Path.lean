import AchatesProof.Tv.AbsFrame

/-! Inversion of the library rows at a field or array element. These facts
retain the raw identity and the declaring-class key; a model projection is
never substituted for either. Constructor placeholders stay at the immediate
field boundary, while elements always use ordinary abstraction. -/
namespace Sem.Tv
open Ir

theorem objectFields_inv (h : Heap) (cls : String) (v : Val)
    (fields : List (InstanceKey × Val)) (ha : objectFields h cls v = some fields) :
    ∃ n, v = .ref (some n) ∧ h.get n = some (.obj cls fields) := by
  cases v <;> try cases ha
  case ref r =>
    cases r with
    | none => cases ha
    | some n =>
      cases ho : h.get n with
      | none => simp only [objectFields,ho] at ha; cases ha
      | some obj =>
        cases obj with
        | arr _ _ => simp only [objectFields,ho] at ha; cases ha
        | obj actual fs =>
          simp only [objectFields,ho] at ha
          split at ha
          · rename_i hc
            have he : actual = cls := beq_iff_eq.mp hc
            subst actual
            cases ha
            exact ⟨n,rfl,ho⟩
          · cases ha

theorem absField_inv {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (fields : List (InstanceKey × Val)) (cls name : String) (nullable ctor : Bool) (model : α)
    (ha : absField doc h fields cls name nullable ctor = some model) :
    ∃ v, lookup fields (cls,name) = some v ∧
      abstract doc h (nullable || ctor) v = some model := by
  cases hv : lookup fields (cls,name) with
  | none => simp only [absField,hv] at ha; cases ha
  | some v => exact ⟨v,rfl,by simpa [absField,hv] using ha⟩

theorem abstract_ref_some {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (nullable ctor : Bool) (n : Nat) :
    abstract (α := α) doc h nullable (.ref (some n)) ctor =
      if ctor then Abs.ctorAbs doc h (.ref (some n)) else Abs.abs doc h (.ref (some n)) := rfl

/-- Pairwise array abstraction gives both an element and its actual index.
The proof does not identify equal-valued elements at different positions. -/
theorem mapM_get {α β : Type} (f : α → Option β) (xs : List α) (ys : List β)
    (i : Nat) (x : α) (hm : xs.mapM f = some ys) (hx : xs[i]? = some x) :
    ∃ y, ys[i]? = some y ∧ f x = some y := by
  induction xs generalizing ys i with
  | nil => cases i <;> simp at hx
  | cons a rest ih =>
    rw [List.mapM_cons] at hm
    cases ha : f a with
    | none => simp [ha] at hm
    | some b =>
      cases hr : rest.mapM f with
      | none => simp [ha,hr] at hm
      | some bs =>
        have he : b :: bs = ys := by simpa [ha,hr] using hm
        subst ys
        cases i with
        | zero =>
          have he : a = x := by simpa only [List.getElem?_cons_zero,Option.some.injEq] using hx
          subst x
          exact ⟨b,rfl,ha⟩
        | succ i =>
          obtain ⟨y,hy,hf⟩ := ih bs i hr (by simpa only [List.getElem?_cons_succ] using hx)
          exact ⟨y,hy,hf⟩

theorem mapM_get_inv {α β : Type} (f : α → Option β) (xs : List α) (ys : List β)
    (i : Nat) (y : β) (hm : xs.mapM f = some ys) (hy : ys[i]? = some y) :
    ∃ x, xs[i]? = some x ∧ f x = some y := by
  induction xs generalizing ys i with
  | nil =>
    have he : ys = [] := by simpa using hm.symm
    subst ys
    cases i <;> simp at hy
  | cons a rest ih =>
    rw [List.mapM_cons] at hm
    cases ha : f a with
    | none => simp [ha] at hm
    | some b =>
      cases hr : rest.mapM f with
      | none => simp [ha,hr] at hm
      | some bs =>
        have he : b :: bs = ys := by simpa [ha,hr] using hm
        subst ys
        cases i with
        | zero =>
          have he : b = y := by simpa only [List.getElem?_cons_zero,Option.some.injEq] using hy
          subst y
          exact ⟨a,rfl,ha⟩
        | succ i =>
          obtain ⟨x,hx,hf⟩ := ih bs i hr (by simpa only [List.getElem?_cons_succ] using hy)
          exact ⟨x,hx,hf⟩

theorem abs_array_element {α : Type} [Abs α] (doc : Doc) (h : Heap) (n : Nat)
    (elem : Ty) (a : Arr) (xs : JArray α) (i : Nat) (v : Val)
    (ho : h.get n = some (.arr elem a))
    (ha : Abs.abs (α := JArrayRef α) doc h (.ref (some n)) = some (some xs))
    (hv : a.values[i]? = some v) :
    ∃ model, xs.val[i]? = some model ∧ Abs.abs doc h v = some model := by
  obtain ⟨n',elem',a',xs',he,ho',_,_,hm,hmodel⟩ := abs_array_inv doc h _ _ ha
  have hn : n' = n := (Option.some.inj (Val.ref.inj he)).symm
  subst n'
  have he : elem' = elem ∧ a' = a := Obj.arr.inj (Option.some.inj (ho'.symm.trans ho))
  obtain ⟨rfl,rfl⟩ := he
  have he : xs' = xs := (Option.some.inj hmodel).symm
  subst xs'
  exact mapM_get (Abs.abs doc h) _ xs.val i v hm hv

end Sem.Tv
