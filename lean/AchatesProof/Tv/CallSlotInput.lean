import AchatesProof.Tv.CallBorrowed
import AchatesProof.Tv.Allocation
import AchatesProof.Tv.SlotOrigin

/-! A scalar-array slot argument is checked by its actual storage and slot
lookup. It is never inserted into the caller's mutable-root forest. -/
namespace Sem.Tv
open Ir

theorem callee_scalar_nonnull {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (scalar : ScalarArray a)
    (id : String) (m : Method) (e : Entry) (i : Nat) (p : Param)
    (selected : method doc id = some m) (param : (ordinaryParams m)[i]? = some p)
    (heap : e.heap = h) (argument : e.args[i]? = some raw) :
    read doc id (.nonnull i) e := by
  refine ⟨m,raw,p,selected,argument,param,
    Or.inr (call_reference_nonnull raw n view.raw),?_⟩
  rw [heap,view.raw]
  intro x reached
  have same := scalarArray_reach h n elem a view.stored scalar x reached
  subst x
  simp only [view.stored]
  cases a <;> simp_all only [ScalarArray]

theorem accepts_scalar_no_reach (doc : Doc) (h : Heap) (ty : Ty) (raw : Val)
    (scalar : ty.isRef = false) (accepted : accepts doc h ty raw = true) :
    ∀ n, ¬ reach h raw n := by
  cases ty <;> cases raw <;> simp_all [Ty.isRef,accepts,reach]

def SlotNoReach (h : Heap) (st : Statics) (key : FieldKey) : Prop :=
  ∀ raw, lookup st key = some raw → ∀ n, ¬ reach h raw n

theorem slot_no_reach (doc : Doc) (h : Heap) (st : Statics) (key : FieldKey) (raw : Val)
    (slot : lookup st key = some raw) (accepted : accepts doc h key.ty raw = true)
    (scalar : key.ty.isRef = false) : SlotNoReach h st key := by
  intro other same
  have identity := Option.some.inj (same.symm.trans slot)
  subst other
  exact accepts_scalar_no_reach doc h key.ty raw scalar accepted

theorem callee_no_slots (doc : Doc) (id : String) (e : Entry) (keys : List FieldKey)
    (same : reads doc id = keys) (slots : ∀ key ∈ keys, SlotNoReach e.heap e.statics key) :
    ∀ n, ¬ slotReach doc id e.heap e.statics n := by
  intro n ⟨key,member,raw,slot,reached⟩
  exact slots key (same ▸ member) raw slot n reached

theorem callee_scalar_unshared_no_slots {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (scalar : ScalarArray a)
    (id : String) (e : Entry) (i : Nat) (heap : e.heap = h)
    (argument : e.args[i]? = some raw) (empty : ∀ x, ¬ slotReach doc id e.heap e.statics x) :
    read doc id (.unshared i) e := by
  refine ⟨raw,argument,?_,?_⟩
  · rw [heap,view.raw]
    exact leaf_tree doc h n (.arr elem a) view.stored (scalarArray_leaf elem a scalar)
  · intro x _
    exact empty x

theorem callee_scalar_unshared {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (scalar : ScalarArray a)
    (id : String) (e : Entry) (i : Nat) (heap : e.heap = h)
    (argument : e.args[i]? = some raw) (empty : reads doc id = []) :
    read doc id (.unshared i) e := by
  apply callee_scalar_unshared_no_slots view scalar id e i heap argument
  intro x ⟨key,member,_,_,_⟩
  rw [empty] at member
  cases member

theorem callee_slot_path_disjoint {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    {index : Nat} {root : LiveRoot} {other : Val}
    (path : RootPath doc h roots index root other)
    (key : FieldKey) (raw : Val) (readSlot : key ∈ reads doc caller)
    (slot : lookup st key = some raw) (id : String) (e : Entry) (i j : Nat)
    (heap : e.heap = h) (argA : e.args[i]? = some raw) (argB : e.args[j]? = some other) :
    read doc id (.disjoint i j) e := by
  refine ⟨raw,other,argA,argB,?_⟩
  rw [heap]
  intro n hn hm
  exact forest.slots root (List.mem_of_getElem? path.occurrence) n
    ⟨path.reached n hm.1,hm.2⟩ ⟨key,readSlot,raw,slot,hn.1⟩

theorem callee_disjoint_symm (doc : Doc) (id : String) (e : Entry) (i j : Nat)
    (apart : read doc id (.disjoint i j) e) : read doc id (.disjoint j i) e := by
  obtain ⟨a,b,ha,hb,apart⟩ := apart
  exact ⟨b,a,hb,ha,fun n hn hm => apart n hm hn⟩

theorem callee_slot_origin_disjoint {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    {index : Nat} {root : LiveRoot} {other : Val}
    (path : RootPath doc h roots index root other)
    (raw : Val) (origin : SlotOrigin doc caller h st raw)
    (id : String) (e : Entry) (i j : Nat) (heap : e.heap = h)
    (argA : e.args[i]? = some raw) (argB : e.args[j]? = some other) :
    read doc id (.disjoint i j) e := by
  refine ⟨raw,other,argA,argB,?_⟩
  rw [heap]
  intro n hn hm
  exact forest.slots root (List.mem_of_getElem? path.occurrence) n
    ⟨path.reached n hm.1,hm.2⟩ (origin n hn.1)

theorem root_slot_apart {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots) (root : LiveRoot) (member : root ∈ roots)
    (key : FieldKey) (raw : Val) (readSlot : key ∈ reads doc caller) (slot : lookup st key = some raw) :
    ∀ n, fp doc h root.value n → ¬ fp doc h raw n := by
  intro n left right
  exact forest.slots root member n left ⟨key,readSlot,raw,slot,right.1⟩

theorem building_slot_not_reached {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots) (root : LiveRoot) (member : root ∈ roots)
    (key : FieldKey) (raw : Val) (readSlot : key ∈ reads doc caller) (slot : lookup st key = some raw)
    (building : root.building = true) (n : Nat) (identity : root.value = .ref (some n)) :
    ¬ reach h raw n := fun reached =>
  forest.buildingSlots root member building n identity ⟨key,readSlot,raw,slot,reached⟩

theorem ArrayFacts.cell_I {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef JInt} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray JInt}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .I) :
    h.get n = some (.arr .I (.i xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case i actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

theorem ArrayFacts.cell_J {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef JLong} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray JLong}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .J) :
    h.get n = some (.arr .J (.j xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case j actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

theorem ArrayFacts.cell_Z {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef Bool} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray Bool}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .Z) :
    h.get n = some (.arr .Z (.z xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case z actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

theorem ArrayFacts.cell_B {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef JByte} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray JByte}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .B) :
    h.get n = some (.arr .B (.b xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case b actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

theorem ArrayFacts.cell_S {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef JShort} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray JShort}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .S) :
    h.get n = some (.arr .S (.s xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case s actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

theorem ArrayFacts.cell_C {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef JChar} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray JChar}
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .C) :
    h.get n = some (.arr .C (.c xs)) := by
  subst elem
  have valid := view.typeOk
  have values := view.pairwise
  cases a <;> simp only [Arr.typeOk] at valid <;> try contradiction
  case c actual =>
    simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def] at values
    have roundtrip : actual.val.mapM (fun x => some x) = some actual.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    have same : actual = xs := Subtype.ext (Option.some.inj (roundtrip.symm.trans values))
    subst actual
    exact view.stored

/-- Equal scalar-array abstractions identify storage at the already checked
raw identity. Model values do not identify two different heap objects. -/
theorem ArrayFacts.scalar_cell_frame {α : Type} [Abs α] {doc : Doc} {before after : Heap}
    {raw : Val} {model : JArrayRef α} {n n' : Nat} {elem elem' : Ty}
    {a a' : Arr} {xs xs' : JArray α}
    (prior : ArrayFacts doc before raw model n elem a xs)
    (later : ArrayFacts doc after raw model n' elem' a' xs')
    (tag : Ty) (encode : JArray α → Arr) (scalar : ScalarArray a)
    (oldCell : before.get n = some (.arr tag (encode xs)))
    (newCell : after.get n' = some (.arr tag (encode xs'))) :
    HeapFrame before after (reach before raw) := by
  have identity : n = n' := Option.some.inj (Val.ref.inj (prior.raw.symm.trans later.raw))
  have values : xs = xs' := Option.some.inj (prior.modelEq.symm.trans later.modelEq)
  subst n'
  subst xs'
  intro x reached
  rw [prior.raw] at reached
  have same := scalarArray_reach before n elem a prior.stored scalar x reached
  subst x
  exact newCell.trans oldCell.symm

end Sem.Tv
