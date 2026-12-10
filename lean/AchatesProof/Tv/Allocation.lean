import AchatesProof.Tv.Typing
import AchatesProof.Tv.ForestStore

/-! Fresh allocations preserve old roots by actual identity provenance. A
leaf allocation is a primitive array or an object before its constructor:
it has no outgoing non-null edge. Nested allocations and reference moves
must establish their edges separately; they cannot use the leaf rule. -/
namespace Sem.Tv
open Ir

def LeafObject : Obj → Prop
  | .arr _ (.refs xs) => ∀ (i n : Nat), xs.val[i]? ≠ some (some n)
  | .obj _ fs => ∀ (k : InstanceKey) (n : Nat), lookup fs k ≠ some (.ref (some n))
  | _ => True

theorem leaf_no_edge (h : Heap) (n child : Nat) (obj : Obj) (slot : Slot)
    (ho : h.get n = some obj) (hl : LeafObject obj) : ¬ Edge h n slot child := by
  intro he
  cases obj with
  | arr elem a =>
    cases a <;> cases slot <;> simp only [Edge,ho] at he
    case refs.elem xs i => exact hl i child he
  | obj cls fs =>
    cases slot with
    | elem i => simp only [Edge,ho] at he
    | field k => exact hl k child (by simpa only [Edge,ho] using he)

theorem leaf_reach (h : Heap) (root n : Nat) (obj : Obj)
    (ho : h.get root = some obj) (hl : LeafObject obj)
    (hr : reach h (.ref (some root)) n) : n = root := by
  induction hr with
  | refl => rfl
  | @step a b _ slot edge ih =>
    subst a
    exact False.elim (leaf_no_edge h root b obj slot ho hl edge)

theorem leaf_tree (doc : Doc) (h : Heap) (root : Nat) (obj : Obj)
    (ho : h.get root = some obj) (hl : LeafObject obj) : Tree doc h (.ref (some root)) := by
  constructor
  · intro a b x s t ha _ _ hedge _
    have he := leaf_reach h root a obj ho hl ha.1
    subst a
    exact False.elim (leaf_no_edge h root x obj s ho hl hedge)
  · intro a slot n hv ha hedge
    have he := leaf_reach h root a obj ho hl ha.1
    subst a
    exact leaf_no_edge h root n obj slot ho hl hedge

theorem scalarArray_leaf (elem : Ty) (a : Arr) (ha : ScalarArray a) :
    LeafObject (.arr elem a) := by
  cases a <;> simp_all only [ScalarArray,LeafObject]

theorem allocated_array_ready (doc : Doc) (h : Heap) (n : Nat) (elem : Ty) (a : Arr)
    (ho : h.get n = some (.arr elem a)) (ha : ScalarArray a) :
    RootReady doc h ⟨.ref (some n),false,false⟩ := by
  refine ⟨Or.inr (by intro he; cases he),?_⟩
  intro x hx
  have he := leaf_reach h n x (.arr elem a) ho (scalarArray_leaf elem a ha) hx
  subst x
  simp only [ho]
  cases a <;> simp_all only [ScalarArray]

/-- A building object's immediate fields alone may still hold nulls. -/
theorem allocated_object_ready (doc : Doc) (h : Heap) (n : Nat) (cls : String)
    (fs : List (InstanceKey × Val)) (ho : h.get n = some (.obj cls fs))
    (hl : LeafObject (.obj cls fs)) : RootReady doc h ⟨.ref (some n),false,true⟩ := by
  refine ⟨Or.inr (by intro he; cases he),?_⟩
  intro x hx
  have he := leaf_reach h n x (.obj cls fs) ho hl hx
  subst x
  simp only [ho]
  intro decls k f _ _ _ _ hbuild
  rcases hbuild with impossible | impossible
  · cases impossible
  · exact False.elim (impossible rfl)

/-- Frame old roots and the two entry preservation scopes across allocation.
Slots are required to be located: a dangling supplied slot could otherwise
start reaching the newly allocated identity. This is vacuous when reads is
empty, as it is for the stage-3 covered closure. -/
theorem Forest.alloc_frame {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) (he : DomainExtends entry.heap h)
    (hr : ∀ r ∈ roots, Located h r.value) (hs : SlotsLocated doc id h st)
    (hse : SlotsLocated doc id entry.heap entry.statics) :
    Forest doc id entry receiver h' st roots := by
  have hf := heap_alloc_frame h h' obj fresh ha
  have hn := heap_alloc_fresh h h' obj fresh ha
  have hne := alloc_not_in_entry entry.heap h h' obj fresh he ha
  apply forest.frame
  · intro r hm
    exact located_alloc_frame h h' obj fresh r.value ha (hr r hm)
  · intro n hm
    apply hf n
    intro heq
    subst n
    obtain ⟨old,ho⟩ := hs fresh hm
    rw [hn] at ho
    cases ho
  · intro n hm
    apply hf n
    intro heq
    subst n
    obtain ⟨old,ho⟩ := hse fresh hm.1
    rw [hne] at ho
    cases ho
  · intro n cls fs ho _ _
    apply hf n
    intro heq
    subst n
    rw [hne] at ho
    cases ho

theorem Forest.alloc_leaf {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (obj : Obj) (fresh : Nat) (r : LiveRoot)
    (ha : h.alloc obj = some (h',fresh)) (he : DomainExtends entry.heap h)
    (hr : ∀ q ∈ roots, Located h q.value) (hs : SlotsLocated doc id h st)
    (hse : SlotsLocated doc id entry.heap entry.statics)
    (hv : r.value = .ref (some fresh)) (hl : LeafObject obj) (hn : RootReady doc h' r) :
    Forest doc id entry receiver h' st (r :: roots) := by
  have old := forest.alloc_frame obj fresh ha he hr hs hse
  have ho := heap_alloc_get h h' obj fresh ha
  have hq : ∀ q ∈ roots, ¬ reach h' q.value fresh := by
    intro q hm hreach
    exact located_not_fresh h h' obj fresh q.value ha (hr q hm)
      ((val_reach_of_frame h h' q.value (located_alloc_frame h h' obj fresh q.value ha (hr q hm)) fresh).mp hreach)
  have hslot : ¬ slotReach doc id h' st fresh := by
    intro hreach
    obtain ⟨k,hk,v,hv',hvreach⟩ := hreach
    have hloc : Located h v := fun n hn => hs n ⟨k,hk,v,hv',hn⟩
    exact located_not_fresh h h' obj fresh v ha hloc
      ((val_reach_of_frame h h' v (located_alloc_frame h h' obj fresh v ha hloc) fresh).mp hvreach)
  apply old.cons r
  · rw [hv]
    exact leaf_tree doc h' fresh obj ho hl
  · intro q hm
    refine ⟨?_,?_,?_⟩
    · intro n hr' hq'
      have heq := leaf_reach h' fresh n obj ho hl (by simpa only [hv] using hr'.1)
      subst n
      exact hq q hm hq'.1
    · intro _ n hr' hq'
      have heq : fresh = n := Option.some.inj (Val.ref.inj (hv.symm.trans hr'))
      subst n
      exact hq q hm hq'
    · intro _ n hq' hr'
      have heq := leaf_reach h' fresh n obj ho hl (by simpa only [hv] using hr')
      subst n
      exact hq q hm (by rw [hq']; exact Reach.refl)
  · intro n hfp hreach
    have heq := leaf_reach h' fresh n obj ho hl (by simpa only [hv] using hfp.1)
    subst n
    exact hslot hreach
  · exact hn
  · intro _
    exact ⟨fresh,hv⟩
  · intro _ n hr' hreach
    have heq : fresh = n := Option.some.inj (Val.ref.inj (hv.symm.trans hr'))
    subst n
    exact hslot hreach

/-- Typing and provenance carried beside the forest, never extra premises
of `Sem.tv`. Root locations at entry come from actual argument acceptance;
read slots have their separately checked source. -/
structure HeapState (doc : Doc) (id : String) (entry : Entry) (receiver : Option Nat)
    (h : Heap) (st : Statics) (roots : List LiveRoot) : Prop where
  forest : Forest doc id entry receiver h st roots
  typed : h.typed doc
  domain : DomainExtends entry.heap h
  rootsLocated : ∀ r ∈ roots, Located h r.value
  slotsLocated : SlotsLocated doc id h st
  entrySlotsLocated : SlotsLocated doc id entry.heap entry.statics

theorem heapState_entry (doc : Doc) (id : String) (entry : Entry) (receiver : Option Nat)
    (roots : List LiveRoot) (hf : Forest doc id entry receiver entry.heap entry.statics roots)
    (ht : entry.heap.typed doc)
    (hr : ∀ r ∈ roots, ∃ ty, accepts doc entry.heap ty r.value = true)
    (hs : SlotsLocated doc id entry.heap entry.statics) :
    HeapState doc id entry receiver entry.heap entry.statics roots where
  forest := hf
  typed := ht
  domain := domainExtends_refl entry.heap
  rootsLocated r hm := by
    obtain ⟨ty,ha⟩ := hr r hm
    exact located_of_accepts doc entry.heap ty r.value ht ha
  slotsLocated := hs
  entrySlotsLocated := hs

theorem HeapState.alloc_leaf {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (obj : Obj) (fresh : Nat) (r : LiveRoot)
    (ha : h.alloc obj = some (h',fresh)) (ht : ObjectTyped doc h' obj)
    (hv : r.value = .ref (some fresh)) (hl : LeafObject obj) (hn : RootReady doc h' r) :
    HeapState doc id entry receiver h' st (r :: roots) := by
  have typed := typed_alloc doc h h' obj fresh state.typed ha ht
  have domain := domainExtends_alloc h h' obj fresh ha
  have hs : HeapFrame h h' (slotReach doc id h st) := by
    intro n hreach
    apply heap_alloc_frame h h' obj fresh ha n
    intro heq
    subst n
    obtain ⟨old,ho⟩ := state.slotsLocated fresh hreach
    rw [heap_alloc_fresh h h' obj fresh ha] at ho
    cases ho
  refine ⟨state.forest.alloc_leaf obj fresh r ha state.domain state.rootsLocated
      state.slotsLocated state.entrySlotsLocated hv hl hn,typed,
    domainExtends_trans entry.heap h h' state.domain domain,?_,
    slotsLocated_frame doc id h h' st state.slotsLocated hs,state.entrySlotsLocated⟩
  intro q hm
  rcases List.mem_cons.mp hm with heq | hm
  · subst q
    rw [hv]
    exact located_of_stored doc h' fresh obj typed (heap_alloc_get h h' obj fresh ha)
  · exact located_of_domain doc h h' q.value typed domain (state.rootsLocated q hm)

end Sem.Tv
