import AchatesProof.Tv.StaticFrame
/-! Heap reach rooted in a static slot, kept separately from mutable caller roots.
Nested array reads compose actual reach; the anchor frame transports it. -/
namespace Sem.Tv
open Ir
def SlotOrigin (doc : Doc) (id : String) (h : Heap) (st : Statics) (raw : Val) : Prop :=
  ∀ n, reach h raw n → slotReach doc id h st n

theorem StaticValue.origin {doc : Doc} {id : String} {entry : Entry} {key : FieldKey} {raw : Val}
    (value : StaticValue doc id entry key raw) : SlotOrigin doc id entry.heap entry.statics raw :=
  fun _ reached => ⟨key,value.read,raw,value.slot,reached⟩

theorem SlotOrigin.frame {doc : Doc} {id : String} {h h' : Heap} {st : Statics} {raw : Val}
    (origin : SlotOrigin doc id h st raw) (frame : HeapFrame h h' (slotReach doc id h st)) :
    SlotOrigin doc id h' st raw := by
  have localFrame : HeapFrame h h' (reach h raw) := fun n reached => frame n (origin n reached)
  intro n reached
  exact (slotReach_frame doc id h h' st frame n).mpr
    (origin n ((val_reach_of_frame h h' raw localFrame n).mp reached))

theorem SlotOrigin.current {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} {raw : Val}
    (origin : SlotOrigin doc id entry.heap entry.statics raw) (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver h st roots) (same : st = entry.statics) :
    SlotOrigin doc id h st raw := by
  rw [same]
  exact origin.frame (anchor.frame forest)

theorem slotReach_step (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (a b : Nat) (slot : Slot) (inside : slotReach doc id h st a) (edge : Edge h a slot b) :
    slotReach doc id h st b := by
  obtain ⟨key,member,raw,value,reached⟩ := inside
  refine ⟨key,member,raw,value,?_⟩
  cases raw <;> try cases reached
  case ref addr =>
    cases addr with
    | none => cases reached
    | some root => exact reached.step slot edge

theorem slotOrigin_identity (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (raw : Val) (n : Nat) (identity : raw = .ref (some n)) (inside : slotReach doc id h st n) :
    SlotOrigin doc id h st raw := by
  rw [identity]
  intro x reached
  induction reached with
  | refl => exact inside
  | @step a b prior slot edge ih => exact slotReach_step doc id h st a b slot ih edge

theorem SlotOrigin.original {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} {raw : Val}
    (origin : SlotOrigin doc id h st raw) (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver h st roots) (same : st = entry.statics)
    (n : Nat) (identity : raw = .ref (some n)) : SlotOrigin doc id entry.heap entry.statics raw := by
  have inside := origin n (by rw [identity]; exact Reach.refl)
  rw [same] at inside
  exact slotOrigin_identity doc id entry.heap entry.statics raw n identity
    ((slotReach_frame doc id entry.heap h entry.statics (anchor.frame forest) n).mp inside)

theorem SlotOrigin.reach_frame {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} {raw : Val}
    (origin : SlotOrigin doc id entry.heap entry.statics raw) (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver h st roots) : HeapFrame entry.heap h (reach entry.heap raw) :=
  fun n reached => anchor.frame forest n (origin n reached)

theorem SlotOrigin.element {α : Type} [Abs α] {doc : Doc} {id : String} {h : Heap} {st : Statics}
    {raw : Val} (origin : SlotOrigin doc id h st raw) (model : JArrayRef α) (n : Nat)
    (elem : Ty) (a : Arr) (xs : JArray α) (i : Nat) (value : Val)
    (view : ArrayFacts doc h raw model n elem a xs) (slot : a.values[i]? = some value) :
    SlotOrigin doc id h st value := by
  intro x reached
  apply origin x
  rw [view.raw]
  exact reach_array_value_sub h n elem a value view.stored (List.mem_of_getElem? slot) x reached
theorem SlotOrigin.raw_eq {doc : Doc} {id : String} {h : Heap} {st : Statics} {raw value : Val}
    (origin : SlotOrigin doc id h st raw) (same : raw = value) : SlotOrigin doc id h st value := by
  rw [← same]
  exact origin

theorem SlotOrigin.reverse_frame {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} {raw : Val}
    (origin : SlotOrigin doc id entry.heap entry.statics raw) (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver h st roots) : HeapFrame h entry.heap (reach h raw) := by
  have frame := origin.reach_frame anchor forest
  intro n reached
  exact (frame n ((val_reach_of_frame entry.heap h raw frame n).mp reached)).symm
theorem root_slot_origin_apart {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots) (root : LiveRoot) (member : root ∈ roots)
    (raw : Val) (origin : SlotOrigin doc caller h st raw) :
    ∀ n, fp doc h root.value n → ¬ fp doc h raw n := by
  intro n left right
  exact forest.slots root member n left (origin n right.1)

theorem building_slot_origin_not_reached {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots) (root : LiveRoot) (member : root ∈ roots)
    (raw : Val) (origin : SlotOrigin doc caller h st raw)
    (building : root.building = true) (n : Nat) (identity : root.value = .ref (some n)) :
    ¬ reach h raw n := fun reached => forest.buildingSlots root member building n identity (origin n reached)

end Sem.Tv
