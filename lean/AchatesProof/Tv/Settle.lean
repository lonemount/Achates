import AchatesProof.Tv.CallEntry
import AchatesProof.Tv.Allocation

/-! A constructor's building receiver becomes an ordinary root once its own
non-nullable reference fields hold references: its readiness no longer needs
the placeholder exemption, and the building clauses of the forest hold
vacuously. The root's value, and so its tree, separation and slots, are
unchanged. -/
namespace Sem.Tv
open Ir

theorem rootReady_settle (doc : Doc) (h : Heap) (r : LiveRoot) (ready : RootReady doc h r)
    (n : Nat) (cls : String) (fs : List (InstanceKey × Val))
    (raw : r.value = .ref (some n)) (stored : h.get n = some (.obj cls fs))
    (fields : fieldsNonnull doc cls fs = true) :
    RootReady doc h {r with building := false} := by
  refine ⟨ready.1,?_⟩
  intro n' hn'
  by_cases same : n' = n
  · subst same
    rw [stored]
    intro decls key field hd hf ht hnull _
    exact fieldsNonnull_spec doc cls fs fields decls key field hd hf ht hnull
  · have hr := ready.2 n' hn'
    revert hr
    cases h.get n' with
    | none => intro _; trivial
    | some obj =>
      cases obj with
      | arr elem a => cases a <;> intro hr <;> first | trivial | exact hr
      | obj c fs' =>
        intro hr decls key field hd hf ht hnull _
        exact hr decls key field hd hf ht hnull
          (Or.inr (by rw [raw]; intro eq; cases eq; exact same rfl))

theorem Forest.settle {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {r : LiveRoot} {rest : List LiveRoot}
    (forest : Forest doc id entry receiver h st (r :: rest))
    (ready : RootReady doc h {r with building := false}) :
    Forest doc id entry receiver h st ({r with building := false} :: rest) := by
  have member : r ∈ r :: rest := List.mem_cons_self
  have tail : ∀ y ∈ rest, y ∈ r :: rest := fun y hy => List.mem_cons_of_mem r hy
  have pairs := List.pairwise_cons.mp forest.apart
  refine ⟨?_,?_,?_,?_,?_,?_,forest.reads,forest.values⟩
  · intro z hz
    rcases List.mem_cons.mp hz with same | hz
    · subst same; exact forest.trees r member
    · exact forest.trees z (tail z hz)
  · refine List.pairwise_cons.mpr ⟨?_,pairs.2⟩
    intro y hy
    have apart := pairs.1 y hy
    refine ⟨apart.1,?_,apart.2.2⟩
    intro building
    cases building
  · intro z hz
    rcases List.mem_cons.mp hz with same | hz
    · subst same; exact forest.slots r member
    · exact forest.slots z (tail z hz)
  · intro z hz
    rcases List.mem_cons.mp hz with same | hz
    · subst same; exact ready
    · exact forest.ready z (tail z hz)
  · intro z hz building
    rcases List.mem_cons.mp hz with same | hz
    · subst same; cases building
    · exact forest.building z (tail z hz) building
  · intro z hz building
    rcases List.mem_cons.mp hz with same | hz
    · subst same; cases building
    · exact forest.buildingSlots z (tail z hz) building

theorem HeapState.settle {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {r : LiveRoot} {rest : List LiveRoot}
    (state : HeapState doc id entry receiver h st (r :: rest))
    (n : Nat) (cls : String) (fs : List (InstanceKey × Val))
    (raw : r.value = .ref (some n)) (stored : h.get n = some (.obj cls fs))
    (fields : fieldsNonnull doc cls fs = true) :
    HeapState doc id entry receiver h st ({r with building := false} :: rest) where
  forest := Forest.settle state.forest
    (rootReady_settle doc h r (state.forest.ready r List.mem_cons_self) n cls fs raw stored fields)
  typed := state.typed
  domain := state.domain
  rootsLocated z hz := by
    rcases List.mem_cons.mp hz with same | hz
    · subst same; exact state.rootsLocated r List.mem_cons_self
    · exact state.rootsLocated z (List.mem_cons_of_mem r hz)
  slotsLocated := state.slotsLocated
  entrySlotsLocated := state.entrySlotsLocated

end Sem.Tv
