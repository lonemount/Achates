import AchatesProof.Tv.StoreView

/-! Reconstruct the actual library class reader at a heap boundary. A retained
record supplies only its fields; each field still needs its current abstraction,
including reference children. Constructor placeholders are never used at output. -/
namespace Sem.Tv
open Ir

theorem ObjectFacts.at_identity {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields) :
    ObjectFacts h (.ref (some n)) cls n fields := ⟨rfl,view.stored⟩

theorem ArrayFacts.at_identity {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) :
    ArrayFacts doc h (.ref (some n)) model n elem a xs :=
  ⟨rfl,view.stored,view.carrier,view.typeOk,view.pairwise,view.modelEq⟩

/-- A later view at the same identity has the element descriptor already
read: every heap extension of the walk keeps array tags. -/
theorem ArrayFacts.tag_after {α β : Type} [Abs α] [Abs β] {doc : Doc} {h h' : Heap}
    {raw : Val} {model : JArrayRef α} {model' : JArrayRef β} {n n' : Nat} {elem elem' : Ty}
    {a a' : Arr} {xs : JArray α} {xs' : JArray β}
    (before : ArrayFacts doc h raw model n elem a xs) (after : ArrayFacts doc h' raw model' n' elem' a' xs')
    (domain : DomainExtends h h') : elem' = elem := by
  have same : n' = n := Option.some.inj (Val.ref.inj (after.raw.symm.trans before.raw))
  subst same
  exact domainExtends_array h h' n' elem elem' a a' domain before.stored after.stored

theorem ObjectFacts.fields (h : Heap) (raw : Val) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (view : ObjectFacts h raw cls n fields) :
    objectFields h cls raw = some fields := by
  rw [view.raw]
  simp [objectFields,view.stored]

theorem abstract_reference_row {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (raw : Val) (n : Nat) (nullable ctor : Bool) (model : α)
    (identity : raw = .ref (some n))
    (row : (if ctor then Abs.ctorAbs doc h raw else Abs.abs doc h raw) = some model) :
    abstract doc h nullable raw ctor = some model := by
  rw [identity] at row ⊢
  exact row

theorem absField_value {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (fields : List (InstanceKey × Val)) (cls name : String) (nullable ctor : Bool)
    (raw : Val) (model : α) (slot : lookup fields (cls,name) = some raw)
    (row : abstract doc h (nullable || ctor) raw = some model) :
    absField doc h fields cls name nullable ctor = some model := by
  simp only [absField,slot]
  exact row

theorem option_bind_value {α β : Type} (x : Option α) (f : α → Option β) (a : α) (b : β)
    (input : x = some a) (output : f a = some b) : x.bind f = some b := by
  rw [input]
  exact output

theorem option_map_value {α β : Type} (x : Option α) (f : α → β) (a : α)
    (input : x = some a) : x.map f = some (f a) := by
  rw [input]
  rfl

end Sem.Tv
