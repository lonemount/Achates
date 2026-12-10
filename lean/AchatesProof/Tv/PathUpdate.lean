import AchatesProof.Tv.Path
import AchatesProof.Tv.FieldStore

/-! One field or array-index abstraction update. The changed component is
supplied in the post-heap; all other components have explicit frame facts.
These laws use the library's actual Abs rows, including constructor fields. -/
namespace Sem.Tv
open Ir

theorem mapM_congr_get {α β : Type} (f g : α → Option β) (xs : List α)
    (hf : ∀ (i : Nat) v, xs[i]? = some v → g v = f v) : xs.mapM g = xs.mapM f := by
  induction xs with
  | nil => rfl
  | cons a rest ih =>
    rw [List.mapM_cons,List.mapM_cons,hf 0 a rfl,
      ih (fun i v hv => hf (i+1) v hv)]

theorem mapM_set_congr {α β : Type} (f g : α → Option β) (xs : List α) (ys : List β)
    (index : Nat) (value : α) (model : β) (hm : xs.mapM f = some ys)
    (hf : ∀ (i : Nat) v, xs[i]? = some v → i ≠ index → g v = f v)
    (hv : g value = some model) :
    (xs.set index value).mapM g = some (ys.set index model) := by
  induction xs generalizing ys index with
  | nil =>
    have he : ys = [] := by simpa using hm.symm
    subst ys
    rfl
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
        cases index with
        | zero =>
          simp only [List.set_cons_zero,List.mapM_cons,hv]
          have tail := mapM_congr_get f g rest (fun i v hi => hf (i+1) v hi (by omega))
          rw [tail,hr]
          rfl
        | succ index =>
          simp only [List.set_cons_succ,List.mapM_cons,hf 0 a rfl (by omega),ha]
          have tail := ih bs index hr
            (fun i v hi hn => hf (i+1) v hi (Nat.succ_ne_succ_iff.mpr hn))
          rw [tail]
          rfl

/-- Update one raw array element while preserving the abstraction of all
other positions. This also transports a descendant update along an array
path: the selected raw identity may stay equal while its model value changes. -/
theorem abs_array_update {α : Type} [Abs α] (doc : Doc) (h h' : Heap)
    (n : Nat) (elem : Ty) (a a' : Arr) (xs : JArray α) (index : Nat) (value : Val) (model : α)
    (ho : h'.get n = some (.arr elem a'))
    (hc : carrierMatches elem (Abs.descr (α := α)).ty = true) (ht : a'.typeOk elem = true)
    (hm : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val)
    (raw : a'.values = a.values.set index value)
    (frame : ∀ i v, a.values[i]? = some v → i ≠ index →
      Abs.abs (α := α) doc h' v = Abs.abs doc h v)
    (changed : Abs.abs (α := α) doc h' value = some model) :
    Abs.abs (α := JArrayRef α) doc h' (.ref (some n)) = some (some (xs.withElem index model)) := by
  apply abs_array doc h' n elem a' (xs.withElem index model) ho hc ht
  rw [raw]
  exact mapM_set_congr (Abs.abs doc h) (Abs.abs doc h') a.values xs.val index value model hm frame changed

theorem refs_values_update (xs : JArray (Option Nat)) (index : Nat) (value : Option Nat) :
    (Arr.refs (xs.withElem index value)).values = (Arr.refs xs).values.set index (.ref value) := by
  exact List.map_set

/-- A selected field keeps its declaring-class key, even when a different
class has a field with the same source name. -/
theorem absField_replace_same {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (fields : List (InstanceKey × Val)) (cls name : String) (old value : Val)
    (nullable ctor : Bool) (model : α) (hk : lookup fields (cls,name) = some old)
    (ha : abstract doc h (nullable || ctor) value = some model) :
    absField (α := α) doc h (replaceField fields (cls,name) value) cls name nullable ctor = some model := by
  simp only [absField,lookup_replaceField,BEq.rfl,↓reduceIte,hk,Option.map_some]
  exact ha

theorem absField_replace_other {α : Type} [Abs α] (doc : Doc) (h h' : Heap)
    (fields : List (InstanceKey × Val)) (target : InstanceKey) (value : Val)
    (cls name : String) (nullable ctor : Bool) (hne : (cls,name) ≠ target)
    (frame : ∀ v, lookup fields (cls,name) = some v →
      abstract (α := α) doc h' (nullable || ctor) v = abstract doc h (nullable || ctor) v) :
    absField (α := α) doc h' (replaceField fields target value) cls name nullable ctor =
      absField doc h fields cls name nullable ctor := by
  simp only [absField,lookup_replaceField,beq_iff_eq,hne,↓reduceIte]
  cases hv : lookup fields (cls,name) with
  | none => rfl
  | some v => exact frame v hv

end Sem.Tv
