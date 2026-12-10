import AchatesProof.Tv.AllocationStep
import AchatesProof.Tv.CallEntry

/-! Heap-state construction at public and nested entries. Locations are
derived from the decoded raw arguments, independently of model equality.
Changing a call activation resets preservation to reflexivity; continuing
a loop keeps the caller's original entry and its argument identities. -/
namespace Sem.Tv
open Ir

theorem originalArgsLocated_of_args (m : Method) (entry : Entry) (args : List Val)
    (actual : entry.args = args) (located : ∀ a ∈ args, Located entry.heap a) :
    OriginalArgsLocated m entry := by
  intro a member
  have all : a ∈ entry.args := by
    unfold declaredArgs at member
    split at member
    · exact List.mem_of_mem_drop member
    · exact member
  exact located a (actual ▸ all)

/-- The public decoder proves locations once for its actual forest roots.
No assumption about the result or the remainder of the body is involved. -/
theorem heapState_decoded (doc : Doc) (id : String) (entry : Entry) (receiver : Option Nat)
    (roots : List LiveRoot) (forest : Forest doc id entry receiver entry.heap entry.statics roots)
    (typed : entry.heap.typed doc) (located : ∀ r ∈ roots, Located entry.heap r.value)
    (slots : SlotsLocated doc id entry.heap entry.statics) :
    HeapState doc id entry receiver entry.heap entry.statics roots :=
  ⟨forest,typed,domainExtends_refl _,located,slots,slots⟩

/-- A fresh activation has its own original heap. The subset check on read
keys is about the complete syntactic activation, including dead branches. -/
theorem Forest.atEntry {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots) (id : String)
    (entry : Entry) (nextReceiver : Option Nat) (heap : entry.heap = h)
    (_statics : entry.statics = st)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) :
    Forest doc id entry nextReceiver h st roots where
  trees := forest.trees
  apart := forest.apart
  slots r member n reached := by
    rintro ⟨key,hkey,v,hv,hr⟩
    exact forest.slots r member n reached ⟨key,reads key hkey,v,hv,hr⟩
  ready := forest.ready
  building := forest.building
  buildingSlots r member built n actual := by
    rintro ⟨key,hkey,v,hv,hr⟩
    exact forest.buildingSlots r member built n actual ⟨key,reads key hkey,v,hv,hr⟩
  reads := by rw [heap]; exact heapFrame_refl _ _
  values := by rw [heap]; exact keepsValues_refl _ _ _

theorem HeapState.atEntry {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc caller outer receiver h st roots) (id : String)
    (entry : Entry) (nextReceiver : Option Nat) (heap : entry.heap = h)
    (statics : entry.statics = st)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) :
    HeapState doc id entry nextReceiver h st roots := by
  have slots : SlotsLocated doc id h st := by
    rintro n ⟨key,hkey,v,hv,hr⟩
    exact state.slotsLocated n ⟨key,reads key hkey,v,hv,hr⟩
  refine ⟨state.forest.atEntry id entry nextReceiver heap statics reads,state.typed,?_,
    state.rootsLocated,slots,?_⟩
  · rw [heap]; exact domainExtends_refl _
  · rw [heap,statics]; exact slots

/-- The callee's raw arguments may include repeated immutable occurrences.
Membership is enough for location, while separation is checked separately. -/
theorem HeapState.argsLocated {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc caller outer receiver h st roots) (m : Method)
    (entry : Entry) (heap : entry.heap = h)
    (args : ∀ a ∈ entry.args, ∃ r ∈ roots, r.value = a) : OriginalArgsLocated m entry := by
  apply originalArgsLocated_of_args m entry entry.args rfl
  intro a member
  obtain ⟨r,hr,rfl⟩ := args a member
  rw [heap]
  exact state.rootsLocated r hr

/-- A loop's new binder order changes root positions, while preserving the
original activation, read slots and original-argument locations. -/
theorem HeapState.perm {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots reordered : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (order : roots.Perm reordered) :
    HeapState doc id entry receiver h st reordered :=
  ⟨state.forest.perm order,state.typed,state.domain,
    fun r member => state.rootsLocated r (order.symm.subset member),state.slotsLocated,state.entrySlotsLocated⟩

/-- A heap state keeps a prefix of its occurrences: a loop's repeat edge
drops the occurrences its iteration allocated. -/
theorem HeapState.prefix {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {kept rest : List LiveRoot}
    (state : HeapState doc id entry receiver h st (kept ++ rest)) :
    HeapState doc id entry receiver h st kept :=
  state.restrict (List.sublist_append_left kept rest)

end Sem.Tv
