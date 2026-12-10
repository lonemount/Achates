import AchatesProof.Tv.Reference

/-! Frame laws for the library's abstraction rows. `Abs` itself promises no
frame law: these proofs must be constructed from its actual instances. No
validator-defined abstraction instance is introduced. -/
namespace Sem.Tv
open Ir

def AbsFrame (α : Type) [Abs α] : Prop :=
  ∀ doc h h' v, HeapFrame h h' (reach h v) →
    Abs.abs (α := α) doc h' v = Abs.abs doc h v ∧
    Abs.ctorAbs (α := α) doc h' v = Abs.ctorAbs doc h v

theorem absFrame_int : AbsFrame JInt := fun _ _ _ _ _ => ⟨rfl,rfl⟩
theorem absFrame_long : AbsFrame JLong := fun _ _ _ _ _ => ⟨rfl,rfl⟩
theorem absFrame_bool : AbsFrame Bool := fun _ _ _ _ _ => ⟨rfl,rfl⟩
theorem absFrame_byte : AbsFrame JByte := fun _ _ _ _ _ => ⟨rfl,rfl⟩
theorem absFrame_short : AbsFrame JShort := fun _ _ _ _ _ => ⟨rfl,rfl⟩

theorem abstract_of_frame {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (h h' : Heap) (v : Val) (nullable ctor : Bool)
    (hf : HeapFrame h h' (reach h v)) :
    abstract (α := α) doc h' nullable v ctor = abstract doc h nullable v ctor :=
  abstract_frame doc h h' v nullable ctor (law doc h h' v hf).1 (law doc h h' v hf).2

theorem reach_array_value_sub (h : Heap) (n : Nat) (elem : Ty) (a : Arr) (v : Val)
    (ho : h.get n = some (.arr elem a)) (hv : v ∈ a.values) :
    ∀ x, reach h v x → reach h (.ref (some n)) x := by
  cases a with
  | z a | b a | s a | c a | i a | j a =>
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hv
    simp only [reach, false_implies, implies_true]
  | refs a =>
    obtain ⟨v,hm,rfl⟩ := List.mem_map.mp hv
    obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp hm
    exact reach_elem_sub h n elem a i v ho hi

theorem absFrame_array {α : Type} [Abs α] (element : AbsFrame α) :
    AbsFrame (JArrayRef α) := by
  intro doc h h' v hf
  have ha : Abs.abs (α := JArrayRef α) doc h' v = Abs.abs doc h v := by
    cases v <;> try rfl
    case ref r =>
      cases r with
      | none => rfl
      | some n =>
        apply abs_array_frame doc h h' n (hf n Reach.refl)
        intro elem a ho child hm
        exact (element doc h h' child (fun x hx =>
          hf x (reach_array_value_sub h n elem a child ho hm x hx))).1
  exact ⟨ha,ha⟩

/-- Every generated class field is read from the same concrete object record
as its abstraction. This supplies its child's frame from the parent's full
reach, including immutable children shared with other roots. -/
theorem absField_of_frame {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (h h' : Heap) (n : Nat) (actual : String)
    (fields : List (InstanceKey × Val)) (cls name : String) (nullable ctor : Bool)
    (ho : h.get n = some (.obj actual fields))
    (hf : HeapFrame h h' (reach h (.ref (some n)))) :
    absField (α := α) doc h' fields cls name nullable ctor =
      absField doc h fields cls name nullable ctor := by
  apply absField_frame doc h h' fields cls name nullable ctor
  intro v hv
  exact abstract_of_frame law doc h h' v (nullable || ctor) false (fun x hx =>
    hf x (reach_field_sub h n actual fields (cls,name) v ho hv x hx))

end Sem.Tv
