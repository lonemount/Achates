import AchatesProof.Tv.Path
import AchatesProof.Tv.Typing

/-! Successful object rows expose their actual storage and declaring-class
slots. Primitive field reads use the boundary row's widening operation. These
inversions never identify two references by equality of their model values. -/
namespace Sem.Tv
open Ir

theorem abstract_strict {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (ctor : Bool) (model : α)
    (ha : abstract doc h false v ctor = some model) :
    (if ctor then Abs.ctorAbs doc h v else Abs.abs doc h v) = some model := by
  unfold abstract at ha
  split at ha
  · cases ha
  · exact ha

/-- A successful scalar row cannot have used a nullable placeholder. Its
boundary flag may therefore change, provided this actual instance has no nul. -/
theorem abstract_reflag {α : Type} [Abs α] (doc : Doc) (h : Heap) (v : Val)
    (nullable other ctor : Bool) (model : α) (nul : Abs.nul (α := α) = none)
    (row : abstract doc h nullable v ctor = some model) :
    abstract doc h other v ctor = some model := by
  unfold abstract at row ⊢
  split at row
  · split at row
    · rw [nul] at row; cases row
    · cases row
  · simpa only [ite_eq_right_iff.mpr fun test => False.elim (‹¬ (v == Val.ref none) = true› test)] using row

theorem option_bind_inv {α β : Type} (x : Option α) (f : α → Option β) (v : β)
    (ha : x.bind f = some v) : ∃ a, x = some a ∧ f a = some v :=
  Option.bind_eq_some_iff.mp ha

theorem option_map_inv {α β : Type} (x : Option α) (f : α → β) (v : β)
    (ha : x.map f = some v) : ∃ a, x = some a ∧ f a = v := by
  obtain ⟨a,hx,hv⟩ := Option.map_eq_some_iff.mp ha
  exact ⟨a,hx,hv⟩

structure ObjectFacts (h : Heap) (v : Val) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) : Prop where
  raw : v = .ref (some n)
  stored : h.get n = some (.obj cls fields)

/-- An object view decoded at a known address keeps that address. -/
theorem ObjectFacts.at_address {h : Heap} {cls : String} {m n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h (.ref (some m)) cls n fields) :
    ObjectFacts h (.ref (some m)) cls m fields := by
  have same : m = n := Option.some.inj (Val.ref.inj view.raw)
  subst same
  exact view

theorem object_facts (h : Heap) (v : Val) (cls : String)
    (fields : List (InstanceKey × Val)) (ha : objectFields h cls v = some fields) :
    ∃ n, ObjectFacts h v cls n fields := by
  obtain ⟨n,hv,ho⟩ := objectFields_inv h cls v fields ha
  exact ⟨n,hv,ho⟩

structure FieldFacts (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (cls name : String) (field : Field) (value : Val) : Prop where
  stored : lookup fields (cls,name) = some value
  accepted : accepts doc h field.ty value = true

/-- The entry heap's typing premise supplies the descriptor check of the
actual slot. A model field value does not supply dynamic reference typing. -/
theorem typed_field_accepts (doc : Doc) (h : Heap) (n : Nat) (actual : String)
    (fields : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (key : InstanceKey) (field : Field) (value : Val)
    (typed : h.typed doc) (stored : h.get n = some (.obj actual fields))
    (selected : fieldsOf doc actual = some decls) (member : (key,field) ∈ decls)
    (slot : lookup fields key = some value) : accepts doc h field.ty value = true := by
  obtain ⟨_,hf⟩ := fieldsTyped_complete doc h actual fields decls
    (typed_get doc h n _ typed stored).2 selected
  obtain ⟨v,hv,ht⟩ := hf key field member
  have same := Option.some.inj (hv.symm.trans slot)
  subst v
  exact ht

/-- Every successful primitive field row determines its widened IR load.
The descriptor check distinguishes char from its definitionally equal short
carrier; neither row can license the other storage constructor. -/
theorem field_read_I (doc : Doc) (h : Heap) (v : Val) (model : JInt) (nullable ctor : Bool)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.int model) := by
  cases v <;> simp_all [abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfield_def,JField.loadField,pureValue]

theorem field_read_J (doc : Doc) (h : Heap) (v : Val) (model : JLong) (nullable ctor : Bool)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.long model) := by
  cases v <;> simp_all [abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfield_def,JField.loadField,pureValue]

theorem field_read_Z (doc : Doc) (h : Heap) (v : Val) (model : Bool) (nullable ctor : Bool)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.int (if model then 1 else 0)) := by
  cases v <;> simp_all [abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfieldZ_def,JField.loadField,pureValue]

theorem field_read_B (doc : Doc) (h : Heap) (v : Val) (model : JByte) (nullable ctor : Bool)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.int (model.signExtend 32)) := by
  cases v <;> simp_all [abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfieldB_def,JField.loadField,pureValue]

theorem field_read_S (doc : Doc) (h : Heap) (v : Val) (model : JShort) (nullable ctor : Bool)
    (typed : accepts doc h .S v = true)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.int (model.signExtend 32)) := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfieldS_def,JField.loadField,pureValue]

theorem field_read_C (doc : Doc) (h : Heap) (v : Val) (model : JChar) (nullable ctor : Bool)
    (typed : accepts doc h .C v = true)
    (ha : abstract doc h nullable v ctor = some model) : fieldRead v = some (.int (model.zeroExtend 32)) := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs,fieldRead,
    Java.getfieldC_def,JField.loadField,pureValue]

theorem field_read_ref (n : Option Nat) : fieldRead (.ref n) = some (.ref n) := by
  simp [fieldRead,Java.getfield_def,JField.loadField,pureValue]

/-- A read that yields a reference read that reference. -/
theorem fieldRead_ref_inv {v : Val} {r : Option Nat} (h : fieldRead v = some (.ref r)) : v = .ref r := by
  cases v <;> simp_all [fieldRead,Java.getfield_def,Java.getfieldZ_def,Java.getfieldB_def,
    Java.getfieldS_def,Java.getfieldC_def,JField.loadField,pureValue]

theorem read_assign (doc : Doc) (s : St) (p : Place) (v : Val)
    (hr : readPlace doc s p = some v) : evalAssign doc s (.load p) = some (s,v) := by
  simp only [evalAssign,hr]
  rfl

end Sem.Tv
