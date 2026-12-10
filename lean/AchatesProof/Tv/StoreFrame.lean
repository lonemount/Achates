import AchatesProof.Tv.StoreView
import AchatesProof.Tv.AbsFrame

/-! Retained views across scalar stores. Separation comes from actual storage
or root occurrences. Array rows also need their elements framed. -/
namespace Sem.Tv
open Ir

theorem ObjectFacts.frame (h h' : Heap) (raw : Val) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (view : ObjectFacts h raw cls n fields)
    (same : h'.get n = h.get n) : ObjectFacts h' raw cls n fields :=
  ⟨view.raw,same.trans view.stored⟩

theorem ObjectFacts.reach_frame (h h' : Heap) (raw : Val) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (view : ObjectFacts h raw cls n fields)
    (frame : HeapFrame h h' (reach h raw)) : ObjectFacts h' raw cls n fields :=
  view.frame h h' raw cls n fields (frame n (by rw [view.raw]; exact Reach.refl))

theorem heapFrame_raw (h h' : Heap) (raw value : Val) (same : raw = value)
    (frame : HeapFrame h h' (reach h value)) : HeapFrame h h' (reach h raw) := by
  rw [same]
  exact frame

theorem root_array_mutable (doc : Doc) (h : Heap) (root : LiveRoot)
    (n : Nat) (elem : Ty) (a : Arr) (raw : root.value = .ref (some n))
    (stored : h.get n = some (.arr elem a)) : fp doc h root.value n :=
  ⟨by rw [raw]; exact Reach.refl,by simp only [stored]⟩

theorem root_object_mutable (doc : Doc) (h : Heap) (root : LiveRoot)
    (n : Nat) (cls : String) (fields : List (InstanceKey × Val))
    (raw : root.value = .ref (some n)) (stored : h.get n = some (.obj cls fields))
    (owned : valueClass doc cls = false) : fp doc h root.value n :=
  ⟨by rw [raw]; exact Reach.refl,by simp only [stored]; exact owned⟩

theorem FieldFacts.tags (doc : Doc) (h h' : Heap) (fields : List (InstanceKey × Val))
    (cls name : String) (field : Field) (value : Val)
    (view : FieldFacts doc h fields cls name field value) (tags : TagsPreserved h h') :
    FieldFacts doc h' fields cls name field value :=
  ⟨view.stored,accepts_of_tags doc h h' field.ty value tags view.accepted⟩

theorem ArrayFacts.frame {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (h h' : Heap) (raw : Val) (model : JArrayRef α) (n : Nat)
    (elem : Ty) (a : Arr) (xs : JArray α) (view : ArrayFacts doc h raw model n elem a xs)
    (frame : HeapFrame h h' (reach h raw)) : ArrayFacts doc h' raw model n elem a xs := by
  refine ⟨view.raw,?_,view.carrier,view.typeOk,?_,view.modelEq⟩
  · exact (frame n (by rw [view.raw]; exact Reach.refl)).trans view.stored
  · rw [mapM_abs_congr doc h h' a.values]
    · exact view.pairwise
    · intro v hv
      apply (law doc h h' v _).1
      intro x hx
      apply frame x
      rw [view.raw]
      exact reach_array_value_sub h n elem a v view.stored hv x hx

/-- Primitive arrays have no outgoing edges. Incoming references do not
change this fact; a reference-element array cannot use this premise. -/
theorem scalarArray_reach (h : Heap) (n : Nat) (elem : Ty) (a : Arr)
    (stored : h.get n = some (.arr elem a)) (scalar : ScalarArray a) :
    ∀ x, Reach h n x → x = n := by
  intro x reached
  induction reached with
  | refl => rfl
  | step _ slot edge ih =>
    rw [ih] at edge
    cases a <;> try contradiction
    all_goals cases slot <;> simp only [Edge,stored] at edge

/-- An array whose decoded tag is a scalar type has scalar storage. -/
theorem ArrayFacts.scalarArray {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem tag : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (same : elem = tag)
    (scalar : tag.isRef = false) : ScalarArray a := by
  have ht := view.typeOk
  subst elem
  cases a <;> simp only [ScalarArray]
  cases tag <;> simp_all [Arr.typeOk,Ty.isRef]

theorem scalarArray_set_frame (h : Heap) (raw : Val) (n target : Nat)
    (elem : Ty) (a : Arr) (replacement : Obj) (value : raw = .ref (some n))
    (stored : h.get n = some (.arr elem a)) (scalar : ScalarArray a) (different : n ≠ target) :
    HeapFrame h (h.set target replacement) (reach h raw) := by
  apply heap_set_frame
  intro x reached
  rw [value] at reached
  have same := scalarArray_reach h n elem a stored scalar x reached
  exact same ▸ different

theorem ObjectFacts.set_frame (h : Heap) (raw : Val) (cls : String) (n target : Nat)
    (fields : List (InstanceKey × Val)) (replacement : Obj)
    (view : ObjectFacts h raw cls n fields) (different : n ≠ target) :
    ObjectFacts (h.set target replacement) raw cls n fields := by
  apply view.frame
  simp only [heap_get_set,beq_iff_eq,different,↓reduceIte]

/-- Select root occurrences by position, including equal immutable values. -/
theorem Forest.apart_at {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (i j : Nat) (a b : LiveRoot)
    (left : roots[i]? = some a) (right : roots[j]? = some b) (different : i ≠ j) :
    RootsApart doc h a b := by
  obtain ⟨hi,ha⟩ := List.getElem?_eq_some_iff.mp left
  obtain ⟨hj,hb⟩ := List.getElem?_eq_some_iff.mp right
  subst a
  subst b
  rcases Nat.lt_or_gt_of_ne different with lt | gt
  · exact forest.apart.rel_getElem_of_lt hi hj lt
  · exact rootsApart_symm doc h _ _ (forest.apart.rel_getElem_of_lt hj hi gt)

theorem RootsApart.store_frame (doc : Doc) (h : Heap) (a b : LiveRoot)
    (target : Nat) (replacement : Obj) (apart : RootsApart doc h a b)
    (mutable : fp doc h a.value target ∨
      (a.building = true ∧ a.value = .ref (some target))) :
    HeapFrame h (h.set target replacement) (reach h b.value) := by
  apply heap_set_reach_frame
  rcases mutable with mutable | ⟨building,raw⟩
  · intro reached
    exact apart.1 target mutable ⟨reached,mutable.2⟩
  · exact apart.2.1 building target raw

theorem RootsApart.array_store_frame (doc : Doc) (h : Heap) (a b : LiveRoot)
    (target : Nat) (elem : Ty) (values : Arr) (replacement : Obj)
    (apart : RootsApart doc h a b) (raw : a.value = .ref (some target))
    (stored : h.get target = some (.arr elem values)) :
    HeapFrame h (h.set target replacement) (reach h b.value) :=
  apart.store_frame doc h a b target replacement
    (Or.inl (root_array_mutable doc h a target elem values raw stored))

theorem RootsApart.object_store_frame (doc : Doc) (h : Heap) (a b : LiveRoot)
    (target : Nat) (cls : String) (fields : List (InstanceKey × Val)) (replacement : Obj)
    (apart : RootsApart doc h a b) (raw : a.value = .ref (some target))
    (stored : h.get target = some (.obj cls fields))
    (guard : valueClass doc cls = false ∨ a.building = true) :
    HeapFrame h (h.set target replacement) (reach h b.value) := by
  apply apart.store_frame doc h a b target replacement
  rcases guard with owned | building
  · exact Or.inl (root_object_mutable doc h a target cls fields raw stored owned)
  · exact Or.inr ⟨building,raw⟩

theorem stored_ne (h : Heap) (n target : Nat) (before replacement : Obj)
    (stored : h.get n = some before) (targetStored : h.get target = some replacement)
    (different : before ≠ replacement) : n ≠ target := by
  intro same
  subst target
  exact different (Option.some.inj (stored.symm.trans targetStored))

theorem array_object_ne (elem : Ty) (a : Arr) (cls : String)
    (fields : List (InstanceKey × Val)) : Obj.arr elem a ≠ .obj cls fields := by
  intro same
  cases same

theorem objects_class_ne (cls target : String) (fields other : List (InstanceKey × Val))
    (different : cls ≠ target) : Obj.obj cls fields ≠ .obj target other := by
  intro same
  cases same
  exact different rfl

/-- Distinct tags read through their decoded equations. -/
theorem ty_ne_resolve {a a' b b' : Ty} (ha : a = a') (hb : b = b') (different : a' ≠ b') :
    a ≠ b := by
  subst ha
  subst hb
  exact different

theorem arrays_elem_ne (elem target : Ty) (a other : Arr) (different : elem ≠ target) :
    Obj.arr elem a ≠ .arr target other := by
  intro same
  cases same
  exact different rfl

/-- The proved storage shape reindexes type checks without exposing values. -/
theorem array_set_tags (h : Heap) (n : Nat) (elem actual : Ty) (a before after : Arr)
    (stored : h.get n = some (.arr elem a)) (tag : elem = actual) (storage : a = before)
    (types : ∀ ty, before.typeOk ty = after.typeOk ty)
    (lengths : before.values.length = after.values.length) :
    TagsPreserved h (h.set n (.arr actual after)) := by
  subst elem
  subst a
  exact set_tags h n _ _ stored ⟨rfl,types,lengths⟩

theorem values_length_I (xs ys : JArray JInt) (lengths : ys.val.length = xs.val.length) :
    (Arr.i xs).values.length = (Arr.i ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

theorem values_length_J (xs ys : JArray JLong) (lengths : ys.val.length = xs.val.length) :
    (Arr.j xs).values.length = (Arr.j ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

theorem values_length_Z (xs ys : JArray Bool) (lengths : ys.val.length = xs.val.length) :
    (Arr.z xs).values.length = (Arr.z ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

theorem values_length_B (xs ys : JArray JByte) (lengths : ys.val.length = xs.val.length) :
    (Arr.b xs).values.length = (Arr.b ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

theorem values_length_S (xs ys : JArray JShort) (lengths : ys.val.length = xs.val.length) :
    (Arr.s xs).values.length = (Arr.s ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

theorem values_length_C (xs ys : JArray JChar) (lengths : ys.val.length = xs.val.length) :
    (Arr.c xs).values.length = (Arr.c ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

/-- A store keeps an array's tag: stated over two contents in general, so
that the kernel need not compare the contents themselves. -/
theorem typeOk_I (xs ys : JArray JInt) (ty : Ty) :
    (Arr.i xs).typeOk ty = (Arr.i ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_J (xs ys : JArray JLong) (ty : Ty) :
    (Arr.j xs).typeOk ty = (Arr.j ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_Z (xs ys : JArray Bool) (ty : Ty) :
    (Arr.z xs).typeOk ty = (Arr.z ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_B (xs ys : JArray JByte) (ty : Ty) :
    (Arr.b xs).typeOk ty = (Arr.b ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_S (xs ys : JArray JShort) (ty : Ty) :
    (Arr.s xs).typeOk ty = (Arr.s ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_C (xs ys : JArray JChar) (ty : Ty) :
    (Arr.c xs).typeOk ty = (Arr.c ys).typeOk ty := by
  cases ty <;> rfl

theorem typeOk_refs (xs ys : JArray (Option Nat)) (ty : Ty) :
    (Arr.refs xs).typeOk ty = (Arr.refs ys).typeOk ty := by
  cases ty <;> rfl

theorem values_length_refs (xs ys : JArray (Option Nat)) (lengths : ys.val.length = xs.val.length) :
    (Arr.refs xs).values.length = (Arr.refs ys).values.length := by
  simp only [Arr.values,List.length_map]
  exact lengths.symm

end Sem.Tv
