import AchatesProof.Tv.StoreView
import AchatesProof.Tv.Access
import AchatesProof.Tv.AbsFrame
import AchatesProof.Tv.Allocation

/-! Read provenance protects the original read-slot region. A child is
licensed by its actual heap edge, rather than by membership of the child
in the entry arguments. The scope remains fixed when the current heap changes. -/
namespace Sem.Tv
open Ir

structure ReadSafe (doc : Doc) (id : String) (entry : Entry) (h : Heap) (raw : Val) : Prop where
  avoids : Avoids h (fun n => slotReach doc id entry.heap entry.statics n ∧
    ∀ v ∈ entry.args, ¬ reach entry.heap v n) raw

theorem readSafe_argument (doc : Doc) (id : String) (entry : Entry) (raw : Val)
    (member : raw ∈ entry.args) : ReadSafe doc id entry entry.heap raw := by
  exact ⟨fun n reached scope => scope.2 raw member reached⟩

theorem ReadSafe.raw_eq {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw value : Val}
    (safe : ReadSafe doc id entry h raw) (same : raw = value) : ReadSafe doc id entry h value := by
  rw [← same]
  exact safe

theorem ReadSafe.widen {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw) : ReadSafe doc id entry h (widen raw) :=
  ⟨safe.avoids.widen⟩

theorem ReadSafe.fieldRead {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw value : Val}
    (safe : ReadSafe doc id entry h raw) (read : fieldRead raw = some value) :
    ReadSafe doc id entry h value := by
  have same := Option.some.inj ((fieldRead_widen raw).symm.trans read)
  exact safe.widen.raw_eq same

theorem ReadSafe.field {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (value : Val)
    (view : ObjectFacts h raw cls n fields) (slot : lookup fields key = some value) :
    ReadSafe doc id entry h value := by
  have root := safe.avoids
  rw [view.raw] at root
  exact ⟨avoids_field h _ n cls fields key value view.stored slot root⟩

theorem ReadSafe.element {α : Type} [Abs α] {doc : Doc} {id : String} {entry : Entry}
    {h : Heap} {raw : Val} (safe : ReadSafe doc id entry h raw)
    (model : JArrayRef α) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (index : Nat) (value : Val) (view : ArrayFacts doc h raw model n elem a xs)
    (slot : a.values[index]? = some value) : ReadSafe doc id entry h value := by
  constructor
  intro x reached
  apply safe.avoids x
  rw [view.raw]
  exact reach_array_value_sub h n elem a value view.stored (List.mem_of_getElem? slot) x reached

theorem ReadSafe.sameGraph {doc : Doc} {id : String} {entry : Entry} {h h' : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw)
    (edges : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) :
    ReadSafe doc id entry h' raw :=
  ⟨fun n reached => safe.avoids n ((val_reach_of_edges h h' edges raw n).mp reached)⟩

theorem ReadSafe.frame {doc : Doc} {id : String} {entry : Entry} {h h' : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw) (frame : HeapFrame h h' (reach h raw)) :
    ReadSafe doc id entry h' raw := ⟨avoids_frame h h' _ raw frame safe.avoids⟩

/-- Freshness concerns every reachable identity. Located original slots are
essential: an arbitrary dangling supplied slot may name a future allocation. -/
theorem readSafe_fresh (doc : Doc) (id : String) (entry : Entry) (h : Heap) (raw : Val)
    (fresh : ∀ n, reach h raw n → entry.heap.get n = none)
    (slots : SlotsLocated doc id entry.heap entry.statics) : ReadSafe doc id entry h raw := by
  constructor
  intro n reached scope
  obtain ⟨obj,stored⟩ := slots n scope.1
  rw [fresh n reached] at stored
  cases stored

theorem readSafe_leaf (doc : Doc) (id : String) (entry : Entry) (h : Heap) (n : Nat) (obj : Obj)
    (stored : h.get n = some obj) (leaf : LeafObject obj) (fresh : entry.heap.get n = none)
    (slots : SlotsLocated doc id entry.heap entry.statics) :
    ReadSafe doc id entry h (.ref (some n)) := by
  apply readSafe_fresh doc id entry h (.ref (some n)) _ slots
  intro x reached
  have same := leaf_reach h n x obj stored leaf reached
  subst x
  exact fresh

theorem ReadSafe.store_scope {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw) (target : Nat) (identity : raw = .ref (some target)) :
    ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target := by
  intro n slots outside same
  subst n
  apply safe.avoids target _ ⟨slots,outside⟩
  rw [identity]
  exact Reach.refl

end Sem.Tv
