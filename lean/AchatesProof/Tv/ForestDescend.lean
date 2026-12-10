import AchatesProof.Tv.CallBorrowed
import AchatesProof.Tv.RootPath

/-! A value held below a live root occurrence takes that occurrence's place:
the root's tree, separation, slots and readiness hold of what the value
reaches. Only a root that is not a building receiver is replaced; every other
occurrence and the forest's entry clauses are unchanged. -/
namespace Sem.Tv
open Ir

theorem rootReady_descend (doc : Doc) (h : Heap) (r : LiveRoot) (v : Val)
    (hb : r.building = false) (hv : v ≠ .ref none)
    (sub : ∀ n, reach h v n → reach h r.value n) (ready : RootReady doc h r) :
    RootReady doc h {value := v} := by
  refine ⟨Or.inr hv,?_⟩
  intro n hn
  have old := ready.2 n (sub n hn)
  revert old
  cases h.get n with
  | none => intro _; trivial
  | some obj =>
    cases obj with
    | arr elem a =>
      cases a <;> intro old <;> first | trivial | exact old
    | obj cls fs =>
      intro old decls k f hd hf ht hn' _
      exact old decls k f hd hf ht hn' (Or.inl hb)

theorem rootsApart_descend (doc : Doc) (h : Heap) (r y : LiveRoot) (v : Val)
    (sub : ∀ n, reach h v n → reach h r.value n) (apart : RootsApart doc h r y) :
    RootsApart doc h {value := v} y := by
  refine ⟨fun n hn => apart.1 n ⟨sub n hn.1,hn.2⟩,?_,?_⟩
  · intro building
    cases building
  · intro building n identity reached
    exact apart.2.2 building n identity (sub n reached)

/-- The occurrence at `index` is replaced by the value its root path reaches,
placed first; the others keep their order. -/
theorem Forest.descend {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} {index : Nat} {r : LiveRoot} {v : Val}
    (forest : Forest doc id entry receiver h st roots)
    (path : RootPath doc h roots index r v) (hb : r.building = false) (hv : v ≠ .ref none)
    (typed : h.typed doc) (layout : valueLayout doc = true) :
    Forest doc id entry receiver h st ({value := v} :: roots.eraseIdx index) := by
  have member : r ∈ roots := List.mem_of_getElem? path.occurrence
  have rest : ∀ y ∈ roots.eraseIdx index, y ∈ roots := fun y hy => List.mem_of_mem_eraseIdx hy
  have others : ∀ y ∈ roots.eraseIdx index, RootsApart doc h r y := by
    intro y hy
    obtain ⟨j,hj,same⟩ := List.getElem_of_mem hy
    have bound : index < roots.length := by
      obtain ⟨hi,_⟩ := List.getElem?_eq_some_iff.mp path.occurrence
      exact hi
    have atIndex : roots[index] = r := (List.getElem?_eq_some_iff.mp path.occurrence).2
    rw [List.getElem_eraseIdx] at same
    have pairwise := List.pairwise_iff_getElem.mp forest.apart
    split at same
    · have lt : j < index := by omega
      have r' := pairwise j index (by omega) bound lt
      rw [atIndex,same] at r'
      exact rootsApart_symm doc h y r r'
    · have lt : index < j + 1 := by omega
      have r' := pairwise index (j + 1) bound (by rw [List.length_eraseIdx_of_lt bound] at hj; omega) lt
      rw [atIndex,same] at r'
      exact r'
  refine ⟨?_,?_,?_,?_,?_,?_,forest.reads,forest.values⟩
  · intro z hz
    rcases List.mem_cons.mp hz with same | hz
    · subst same
      exact tree_of_subreach doc h r.value v typed layout (forest.trees r member) path.reached
    · exact forest.trees z (rest z hz)
  · refine List.pairwise_cons.mpr ⟨?_,forest.apart.sublist (List.eraseIdx_sublist roots index)⟩
    intro y hy
    exact rootsApart_descend doc h r y v path.reached (others y hy)
  · intro z hz n hn
    rcases List.mem_cons.mp hz with same | hz
    · subst same
      exact forest.slots r member n ⟨path.reached n hn.1,hn.2⟩
    · exact forest.slots z (rest z hz) n hn
  · intro z hz
    rcases List.mem_cons.mp hz with same | hz
    · subst same
      exact rootReady_descend doc h r v hb hv path.reached (forest.ready r member)
    · exact forest.ready z (rest z hz)
  · intro z hz building
    rcases List.mem_cons.mp hz with same | hz
    · subst same
      cases building
    · exact forest.building z (rest z hz) building
  · intro z hz building
    rcases List.mem_cons.mp hz with same | hz
    · subst same
      cases building
    · exact forest.buildingSlots z (rest z hz) building

end Sem.Tv
