import AchatesProof.Tv.ArrayView
import AchatesProof.Tv.FieldStore
import AchatesProof.Tv.Typing
import AchatesProof.Tv.PathUpdate
import AchatesProof.Array

/-! Concrete scalar stores retain the actual heap address and stored tag.
Model equations are checked separately from graph and typing preservation. -/
namespace Sem.Tv
open Ir

theorem array_storage_I (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef JInt) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JInt)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .I) :
    a = .i xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.i (Subtype.ext (Option.some.inj hp))

theorem array_storage_J (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef JLong) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JLong)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .J) :
    a = .j xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.j (Subtype.ext (Option.some.inj hp))

theorem array_storage_Z (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef Bool) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray Bool)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .Z) :
    a = .z xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.z (Subtype.ext (Option.some.inj hp))

theorem array_storage_B (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef JByte) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JByte)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .B) :
    a = .b xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.b (Subtype.ext (Option.some.inj hp))

theorem array_storage_S (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef JShort) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JShort)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .S) :
    a = .s xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.s (Subtype.ext (Option.some.inj hp))

theorem array_storage_C (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef JChar) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JChar)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .C) :
    a = .c xs := by
  subst elem
  have ht := view.typeOk
  have hp := view.pairwise
  cases a <;> simp only [Arr.typeOk,Bool.false_eq_true] at ht
  all_goals try contradiction
  all_goals
    rename_i values
    simp only [Arr.values,List.mapM_map,Function.comp_def,Abs.abs] at hp
    have mapped : values.val.mapM (fun x => some x) = some values.val :=
      List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
    rw [mapped] at hp
    exact congrArg Arr.c (Subtype.ext (Option.some.inj hp))

/-- Successful scalar stores retain their storage constructor. No reference
store satisfies the scalar premise, including a refs array of nulls. -/
theorem scalarArray_store_tag (a after : Arr) (i : JInt) (value : Val)
    (scalar : ScalarArray a) (stored : a.store i value = some after) :
    ScalarArray after ∧ ∀ ty, a.typeOk ty = after.typeOk ty := by
  cases a <;> cases value <;> simp only [Arr.store] at stored <;> try cases stored
  all_goals try contradiction
  all_goals
    obtain ⟨xs,_,same⟩ := Option.map_eq_some_iff.mp stored
    subst after
    exact ⟨trivial,fun ty => by cases ty <;> rfl⟩

/-- Scalar storage has no heap-dependent descriptor checks. -/
theorem scalarArray_objectTyped (doc : Doc) (h : Heap) (elem : Ty) (a : Arr)
    (scalar : ScalarArray a) (typed : a.typeOk elem = true) :
    ObjectTyped doc h (.arr elem a) := by
  refine ⟨typed,?_⟩
  cases a <;> cases elem <;> simp only [Arr.typeOk,Bool.false_eq_true] at typed
  all_goals try contradiction
  all_goals
    intro v member
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp member
    rfl

theorem scalarArray_store_typed (doc : Doc) (h : Heap) (target : Nat) (elem : Ty)
    (a after : Arr) (i : JInt) (value : Val) (typed : h.typed doc)
    (old : h.get target = some (.arr elem a)) (scalar : ScalarArray a)
    (stored : a.store i value = some after) (lengths : a.values.length = after.values.length) :
    (h.set target (.arr elem after)).typed doc := by
  obtain ⟨scalarAfter,tag⟩ := scalarArray_store_tag a after i value scalar stored
  apply typed_set doc h target (.arr elem a) (.arr elem after) typed old ⟨rfl,tag,lengths⟩
  apply scalarArray_objectTyped doc _ elem after scalarAfter
  rw [← tag elem]
  exact (typed_get doc h target _ typed old).2.1

/-- Field replacement keeps every declared key, including inherited keys. -/
theorem replaceField_keys (fields : List (InstanceKey × Val)) (key : InstanceKey) (value : Val) :
    (replaceField fields key value).map Prod.fst = fields.map Prod.fst := by
  simp only [replaceField,List.map_map]
  congr 1
  funext kv
  simp only [Function.comp_apply]
  split <;> rfl

theorem field_store_typed (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (field : Field) (value : Val)
    (typed : h.typed doc) (old : h.get target = some (.obj cls fields))
    (decls : List (InstanceKey × Field)) (declarations : fieldsOf doc cls = some decls)
    (fieldType : ∀ f, (key,f) ∈ decls → f.ty = field.ty)
    (accepted : accepts doc h field.ty value = true) :
    (h.set target (.obj cls (replaceField fields key value))).typed doc := by
  let post := h.set target (.obj cls (replaceField fields key value))
  have tags : TagsPreserved h post := set_tags h target _ _ old rfl
  obtain ⟨keys,slots⟩ := fieldsTyped_complete doc h cls fields decls
    (typed_get doc h target _ typed old).2 declarations
  apply typed_set doc h target (.obj cls fields) (.obj cls (replaceField fields key value)) typed old rfl
  apply Or.inl
  refine ⟨decls,declarations,?_,?_⟩
  · rw [replaceField_keys]; exact keys
  · intro k f member
    obtain ⟨v,hv,ha⟩ := slots k f member
    by_cases same : k = key
    · subst k
      refine ⟨value,?_,?_⟩
      · simp only [lookup_replaceField,BEq.rfl,↓reduceIte,hv,Option.map_some]
      · rw [fieldType f member]
        exact accepts_of_tags doc h post field.ty value tags accepted
    · refine ⟨v,?_,accepts_of_tags doc h post f.ty v tags ha⟩
      simpa only [lookup_replaceField,beq_iff_eq,same,↓reduceIte] using hv

theorem array_store_I (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JInt)
    (xs after : JArray JInt) (i : JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .I)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.iastore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.int value) =
      some {s with heap := s.heap.set n (.arr .I (.i after))} := by
  have storage := array_storage_I doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .I (.i xs) (.i after) i (.int value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem array_store_J (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JLong)
    (xs after : JArray JLong) (i : JInt) (value : JLong)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .J)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.lastore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.long value) =
      some {s with heap := s.heap.set n (.arr .J (.j after))} := by
  have storage := array_storage_J doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .J (.j xs) (.j after) i (.long value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem array_store_Z (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef Bool)
    (xs after : JArray Bool) (i : JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .Z)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.zastore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.int value) =
      some {s with heap := s.heap.set n (.arr .Z (.z after))} := by
  have storage := array_storage_Z doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .Z (.z xs) (.z after) i (.int value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem array_store_B (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JByte)
    (xs after : JArray JByte) (i : JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .B)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.bastore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.int value) =
      some {s with heap := s.heap.set n (.arr .B (.b after))} := by
  have storage := array_storage_B doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .B (.b xs) (.b after) i (.int value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem array_store_S (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JShort)
    (xs after : JArray JShort) (i : JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .S)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.sastore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.int value) =
      some {s with heap := s.heap.set n (.arr .S (.s after))} := by
  have storage := array_storage_S doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .S (.s xs) (.s after) i (.int value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem array_store_C (doc : Doc) (s : St) (p : Place) (index : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JChar)
    (xs after : JArray JChar) (i : JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .C)
    (base : arrayAt s p = some (n,elem,a)) (hi : evalE doc s index = some (.int i))
    (stored : Java.castore (some xs) i value = .ok after) :
    storePlace doc s (.elem p index) (.int value) =
      some {s with heap := s.heap.set n (.arr .C (.c after))} := by
  have storage := array_storage_C doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  exact store_elem_scalar doc s p index n .C (.c xs) (.c after) i (.int value)
    base hi (by simp only [Arr.store,stored,pureValue,Option.map_some]) (by intro t h; cases h)

theorem field_write_I (doc : Doc) (h : Heap) (old : Val) (value : JInt)
    (accepted : accepts doc h .I old = true) :
    fieldWrite .I old (.int value) = some (.int value) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfield_def,JField.storeField,pureValue]

theorem field_write_J (doc : Doc) (h : Heap) (old : Val) (value : JLong)
    (accepted : accepts doc h .J old = true) :
    fieldWrite .J old (.long value) = some (.long value) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfield_def,JField.storeField,pureValue]

theorem field_write_Z (doc : Doc) (h : Heap) (old : Val) (value : JInt)
    (accepted : accepts doc h .Z old = true) :
    fieldWrite .Z old (.int value) = some (.bool ((value &&& 1#32) == 1#32)) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfieldZ_def,JField.storeField,pureValue]

theorem field_write_B (doc : Doc) (h : Heap) (old : Val) (value : JInt)
    (accepted : accepts doc h .B old = true) :
    fieldWrite .B old (.int value) = some (.byte (value.setWidth 8)) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfieldB_def,JField.storeField,pureValue]

theorem field_write_S (doc : Doc) (h : Heap) (old : Val) (value : JInt)
    (accepted : accepts doc h .S old = true) :
    fieldWrite .S old (.int value) = some (.short (value.setWidth 16)) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfieldS_def,JField.storeField,pureValue]

theorem field_write_C (doc : Doc) (h : Heap) (old : Val) (value : JInt)
    (accepted : accepts doc h .C old = true) :
    fieldWrite .C old (.int value) = some (.char (value.setWidth 16)) := by
  cases old <;> simp_all [accepts,fieldWrite,Java.putfieldC_def,JField.storeField,pureValue]

theorem store_read_scope (doc : Doc) (id : String) (entry : Entry) (raw : Val) (n : Nat)
    (member : raw ∈ entry.args) (identity : raw = .ref (some n)) :
    ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n := by
  subst raw
  exact readScope_not_argument doc id entry (.ref (some n)) n member Reach.refl

/-- Composition keeps the original slot scope after a sequence of scalar
updates. Unchanged edges alone do not supply abstraction preservation. -/
theorem slotBack_step (doc : Doc) (id : String) (entry : Entry) (h h' : Heap) (st : Statics)
    (slots : ∀ n, slotReach doc id h st n → slotReach doc id entry.heap entry.statics n)
    (edges : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) :
    ∀ n, slotReach doc id h' st n → slotReach doc id entry.heap entry.statics n := by
  intro n hn
  exact slots n ((slotReach_of_edges doc id h h' st edges n).mp hn)

theorem array_update_I (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef JInt)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JInt)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .I)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .I (.i after))) raw (some after) n .I (.i after) after ∧
    (h.set n (.arr .I (.i after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .I (.i after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_I doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .I (.i xs)) (.arr .I (.i after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .I (.i after) trivial rfl
  · exact scalarArray_edges h n .I (.i xs) (.i after) ho trivial trivial

theorem array_update_J (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef JLong)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JLong)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .J)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .J (.j after))) raw (some after) n .J (.j after) after ∧
    (h.set n (.arr .J (.j after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .J (.j after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_J doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .J (.j xs)) (.arr .J (.j after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .J (.j after) trivial rfl
  · exact scalarArray_edges h n .J (.j xs) (.j after) ho trivial trivial

theorem array_update_Z (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef Bool)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray Bool)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .Z)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .Z (.z after))) raw (some after) n .Z (.z after) after ∧
    (h.set n (.arr .Z (.z after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .Z (.z after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_Z doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .Z (.z xs)) (.arr .Z (.z after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .Z (.z after) trivial rfl
  · exact scalarArray_edges h n .Z (.z xs) (.z after) ho trivial trivial

theorem array_update_B (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef JByte)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JByte)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .B)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .B (.b after))) raw (some after) n .B (.b after) after ∧
    (h.set n (.arr .B (.b after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .B (.b after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_B doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .B (.b xs)) (.arr .B (.b after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .B (.b after) trivial rfl
  · exact scalarArray_edges h n .B (.b xs) (.b after) ho trivial trivial

theorem array_update_S (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef JShort)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JShort)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .S)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .S (.s after))) raw (some after) n .S (.s after) after ∧
    (h.set n (.arr .S (.s after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .S (.s after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_S doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .S (.s xs)) (.arr .S (.s after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .S (.s after) trivial rfl
  · exact scalarArray_edges h n .S (.s xs) (.s after) ho trivial trivial

theorem array_update_C (doc : Doc) (h : Heap) (raw : Val) (model : JArrayRef JChar)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JChar)
    (typed : h.typed doc) (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .C)
    (lengths : after.val.length = xs.val.length) :
    ArrayFacts doc (h.set n (.arr .C (.c after))) raw (some after) n .C (.c after) after ∧
    (h.set n (.arr .C (.c after))).typed doc ∧
    (∀ x slot y, Edge (h.set n (.arr .C (.c after))) x slot y ↔ Edge h x slot y) := by
  have storage := array_storage_C doc h raw model n elem a xs view tag
  subst elem
  subst a
  have ho := view.stored
  refine ⟨⟨view.raw,heap_get_set_same h n _ _ ho,rfl,rfl,?_,rfl⟩,?_,?_⟩
  · simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
    exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)
  · apply typed_set doc h n (.arr .C (.c xs)) (.arr .C (.c after)) typed ho
      ⟨rfl,fun ty => by cases ty <;> rfl,by simp only [Arr.values,List.length_map]; exact lengths.symm⟩
    exact scalarArray_objectTyped doc _ .C (.c after) trivial rfl
  · exact scalarArray_edges h n .C (.c xs) (.c after) ho trivial trivial

theorem array_forest_update_I (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef JInt) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JInt)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .I)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .I (.i after))) st roots := by
  have storage := array_storage_I doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .I (.i xs) (.i after) view.stored trivial trivial readScope

theorem array_forest_update_J (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef JLong) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JLong)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .J)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .J (.j after))) st roots := by
  have storage := array_storage_J doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .J (.j xs) (.j after) view.stored trivial trivial readScope

theorem array_forest_update_Z (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef Bool) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray Bool)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .Z)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .Z (.z after))) st roots := by
  have storage := array_storage_Z doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .Z (.z xs) (.z after) view.stored trivial trivial readScope

theorem array_forest_update_B (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef JByte) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JByte)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .B)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .B (.b after))) st roots := by
  have storage := array_storage_B doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .B (.b xs) (.b after) view.stored trivial trivial readScope

theorem array_forest_update_S (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef JShort) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JShort)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .S)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .S (.s after))) st roots := by
  have storage := array_storage_S doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .S (.s xs) (.s after) view.stored trivial trivial readScope

theorem array_forest_update_C (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (raw : Val) (model : JArrayRef JChar) (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JChar)
    (forest : Forest doc id entry receiver h st roots)
    (view : ArrayFacts doc h raw model n elem a xs) (tag : elem = .C)
    (readScope : ∀ x, slotReach doc id entry.heap entry.statics x →
      (∀ v ∈ entry.args, ¬ reach entry.heap v x) → x ≠ n) :
    Forest doc id entry receiver (h.set n (.arr .C (.c after))) st roots := by
  have storage := array_storage_C doc h raw model n elem a xs view tag
  subst elem
  subst a
  exact forest.scalarArrayStore n .C (.c xs) (.c after) view.stored trivial trivial readScope

theorem entry_member (entry : Entry) (args : List Val) (v : Val)
    (same : entry.args = args) (member : v ∈ args) : v ∈ entry.args := by
  rw [same]; exact member

theorem components_entry_args (m : Method) (writes : List Nat) (entry : Entry)
    (args : List Val) (returned : Option Val) (same : entry.args = args) :
    components m writes entry returned = components m writes {entry with args := args} returned := by
  simp only [components,same]

def fieldTypesAt (decls : List (InstanceKey × Field)) (key : InstanceKey) (ty : Ty) : Bool :=
  decls.all fun pair => if pair.1 == key then pair.2.ty == ty else true

theorem fieldTypesAt_sound (decls : List (InstanceKey × Field)) (key : InstanceKey) (ty : Ty)
    (checked : fieldTypesAt decls key ty = true) :
    ∀ f, (key,f) ∈ decls → f.ty = ty := by
  intro f member
  have checked := List.all_eq_true.mp checked (key,f) member
  simp only [BEq.rfl,↓reduceIte] at checked
  exact ty_beq_eq f.ty ty checked

theorem scalar_accepted (doc : Doc) (h : Heap) (ty : Ty) (value : Val)
    (scalar : ty.isRef = false) (accepted : accepts doc h ty value = true) : ScalarValue value := by
  cases ty <;> cases value <;> simp_all [Ty.isRef,accepts,ScalarValue]

theorem field_update (doc : Doc) (h : Heap) (raw : Val) (actual : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (cls name : String) (field : Field) (old value : Val)
    (obj : ObjectFacts h raw actual n fields) (slot : FieldFacts doc h fields cls name field old)
    (accepted : accepts doc h field.ty value = true) :
    ObjectFacts (h.set n (.obj actual (replaceField fields (cls,name) value))) raw actual n
      (replaceField fields (cls,name) value) ∧
    FieldFacts doc (h.set n (.obj actual (replaceField fields (cls,name) value)))
      (replaceField fields (cls,name) value) cls name field value := by
  refine ⟨⟨obj.raw,heap_get_set_same h n _ _ obj.stored⟩,?_,?_⟩
  · simp only [lookup_replaceField,BEq.rfl,↓reduceIte,slot.stored,Option.map_some]
  · exact accepts_of_tags doc h _ field.ty value
      (set_tags h n _ _ obj.stored rfl) accepted

/-- Other keys retain their exact raw values. Tags, including every dynamic
reference tag used by their descriptor checks, survive the object update. -/
theorem field_update_sibling (doc : Doc) (h : Heap) (raw : Val) (actual : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (cls name : String) (value : Val)
    (otherCls otherName : String) (field : Field) (old : Val)
    (obj : ObjectFacts h raw actual n fields)
    (slot : FieldFacts doc h fields otherCls otherName field old)
    (different : ((otherCls,otherName) == (cls,name)) = false) :
    FieldFacts doc (h.set n (.obj actual (replaceField fields (cls,name) value)))
      (replaceField fields (cls,name) value) otherCls otherName field old := by
  refine ⟨?_,?_⟩
  · simpa only [lookup_replaceField,different,Bool.false_eq_true,↓reduceIte] using slot.stored
  · exact accepts_of_tags doc h _ field.ty old
      (set_tags h n _ _ obj.stored rfl) slot.accepted

theorem array_facts_abstract {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (raw : Val) (model : JArrayRef α) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (view : ArrayFacts doc h raw model n elem a xs) (nullable : Bool) :
    abstract doc h nullable raw = some model := by
  rw [view.raw,view.modelEq]
  change Abs.abs doc h (.ref (some n)) = some (some xs)
  exact abs_array doc h n elem a xs view.stored view.carrier view.typeOk view.pairwise

/-- A written reference and a scalar parameter have no unchanged-reference
obligation. The original record index determines this, rather than a local. -/
theorem unchanged_parameter_skipped {α : Type} [Abs α] (doc : Doc) (m : Method)
    (entry : Entry) (h : Heap) (writes : List Nat) (i : Nat)
    (skip : ((ordinaryParams m)[i]?).any (fun p => p.ty.isRef) = false ∨ i ∈ writes) :
    ∀ p v, (ordinaryParams m)[i]? = some p → entry.args[i]? = some v →
      p.ty.isRef = true → i ∉ writes → (isCtor m = false ∨ i ≠ 0) →
      abstract (α := α) doc h p.nullable v = abstract doc entry.heap p.nullable v := by
  intro p _ hp _ href hwrite _
  rcases skip with skip | skip
  · simp only [hp,Option.any_some,href] at skip
    cases skip
  · exact False.elim (hwrite skip)

end Sem.Tv
