import AchatesProof.Tv.Heap

/-! Declaring-class field paths and the constructor's immediate-field row.
Object abstraction itself is still the library macro's instance, never a new
instance supplied by the validator. -/
namespace Sem.Tv
open Ir

theorem objectField_local (doc : Doc) (s : St) (base : String) (n : Nat)
    (actual cls name : String) (fields : List (InstanceKey × Val)) (c : Class) (f : Field) (v : Val)
    (hl : lookup s.locals base = some (.ref (some n)))
    (ho : s.heap.get n = some (.obj actual fields))
    (hs : subclass doc actual cls = some true) (hc : findClass doc cls = some c)
    (hf : c.fields.find? (fun f => f.name == name) = some f)
    (hv : lookup fields (cls,name) = some v) (ht : accepts doc s.heap f.ty v = true) :
    objectField doc s (.local base) cls name = some (n,actual,fields,f,v) := by
  simp [objectField, hl, ho, hs, hc, hf, hv, ht]

theorem read_field (doc : Doc) (s : St) (base : Place) (cls name : String)
    (n : Nat) (actual : String) (fields : List (InstanceKey × Val)) (f : Field) (old v : Val)
    (hf : objectField doc s base cls name = some (n,actual,fields,f,old))
    (hr : fieldRead old = some v) :
    readPlace doc s (.field base cls name) = some v := by
  simp only [readPlace, hf]
  exact hr

theorem store_field (doc : Doc) (s : St) (base : Place) (cls name : String)
    (n : Nat) (actual : String) (fields : List (InstanceKey × Val)) (f : Field) (old v new : Val)
    (hf : objectField doc s base cls name = some (n,actual,fields,f,old))
    (hw : fieldWrite f.ty old v = some new) (ht : accepts doc s.heap f.ty new = true) :
    storePlace doc s (.field base cls name) v = some {s with heap := s.heap.set n (.obj actual (fields.map fun kv =>
        if kv.1 == (cls,name) then (kv.1,new) else kv))} := by
  simp [storePlace, hf, hw, ht]

theorem objectFields_frame (h h' : Heap) (cls : String) (v : Val)
    (hf : HeapFrame h h' (reach h v)) : objectFields h' cls v = objectFields h cls v := by
  cases v <;> try rfl
  case ref r =>
    cases r with
    | none => rfl
    | some n => simp only [objectFields, hf n Reach.refl]

/-- The nullable/constructor choice belongs to this boundary. It cannot be
replaced by a nullable instance or used recursively at an ordinary field. -/
theorem abstract_frame {α : Type} [Abs α] (doc : Doc) (h h' : Heap) (v : Val)
    (nullable ctor : Bool)
    (ha : Abs.abs (α := α) doc h' v = Abs.abs doc h v)
    (hc : Abs.ctorAbs (α := α) doc h' v = Abs.ctorAbs doc h v) :
    abstract (α := α) doc h' nullable v ctor = abstract doc h nullable v ctor := by
  simp only [abstract, ha, hc]

theorem absField_frame {α : Type} [Abs α] (doc : Doc) (h h' : Heap)
    (fields : List (InstanceKey × Val)) (cls name : String) (nullable ctor : Bool)
    (ha : ∀ v, lookup fields (cls,name) = some v →
      abstract (α := α) doc h' (nullable || ctor) v = abstract doc h (nullable || ctor) v) :
    absField (α := α) doc h' fields cls name nullable ctor =
      absField doc h fields cls name nullable ctor := by
  unfold absField
  cases hv : lookup fields (cls,name) with
  | none => rfl
  | some v => exact ha v hv

theorem ctor_receiver (doc : Doc) (id : String) (e : Entry) (m : Method)
    (hm : method doc id = some m) (hc : isCtor m = true) (he : ctorEntry doc id e) :
    ∃ n actual fields, e.args[0]? = some (.ref (some n)) ∧
      e.heap.get n = some (.obj actual fields) ∧
      subclass doc actual (methodClass m) = some true ∧
      (∀ v ∈ e.args.drop 1, ¬ reach e.heap v n) ∧
      ¬ slotReach doc id e.heap e.statics n ∧ Tree doc e.heap (.ref (some n)) ∧
      (∀ v ∈ e.args.drop 1, ∀ x, fp doc e.heap (.ref (some n)) x → ¬ fp doc e.heap v x) ∧
      (∀ x, fp doc e.heap (.ref (some n)) x → ¬ slotReach doc id e.heap e.statics x) := by
  simpa only [ctorEntry, hm, hc, Bool.not_true, Bool.false_eq_true, ↓reduceIte] using he

end Sem.Tv
