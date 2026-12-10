import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.ReadView
import AchatesProof.Array

/-! Indexed array reads retain the actual stored element. Bounds come from
the checked model index; the pairwise row supplies its abstraction, and the
typed heap supplies its descriptor. No model element supplies an identity. -/
namespace Sem.Tv
open Ir

theorem fieldRead_widen (v : Val) : fieldRead v = some (widen v) := by
  cases v <;> simp [fieldRead,widen,Java.getfield_def,Java.getfieldZ_def,
    Java.getfieldB_def,Java.getfieldS_def,Java.getfieldC_def,JField.loadField,pureValue,
    Java.ofBool_def,Java.ofByte_def,Java.ofShort_def,Java.ofChar_def]

theorem array_load_slot (a : Arr) (i : JInt) (v : Val)
    (slot : a.values[i.toNat]? = some v) : a.load i = some (widen v) := by
  cases a <;> simp only [Arr.values,List.getElem?_map] at slot
  all_goals
    obtain ⟨x,hx,rfl⟩ := Option.map_eq_some_iff.mp slot
    obtain ⟨bounds,value⟩ := List.getElem?_eq_some_iff.mp hx
    subst x
    simp [Arr.load,Java.iaload_def,Java.laload_def,Java.zaload_def,Java.baload_def,
      Java.saload_def,Java.caload_def,JArray.loadElem,Java.checkIndex_def,
      JArray.nElems,bounds,pureValue,widen,Java.ofBool_def,Java.ofByte_def,
      Java.ofShort_def,Java.ofChar_def]
    all_goals rfl

theorem array_checkIndex_abs {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (a : Arr) (xs : JArray α) (i : JInt)
    (pairwise : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val) :
    a.checkIndex i = Java.checkIndex (some xs) i := by
  have length := mapM_length _ _ _ pairwise
  cases a <;> simp only [Arr.values,List.length_map] at length
  all_goals simp only [Arr.checkIndex,Java.checkIndex_def,JArray.nElems,length]; rfl

theorem array_checked_bound {α : Type} (xs : JArray α) (i : JInt)
    (checked : Java.checkIndex (some xs) i = .ok ()) : i.toNat < xs.val.length := by
  by_cases bounds : i.toNat < xs.val.length
  · exact bounds
  · simp [Java.checkIndex_def,JArray.nElems,bounds] at checked

theorem array_slot_abs {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (a : Arr) (xs : JArray α) (i : JInt) (bounds : i.toNat < xs.val.length)
    (pairwise : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val) :
    ∃ v, a.values[i.toNat]? = some v ∧ Abs.abs doc h v = some (xs.val[i.toNat]'bounds) :=
  mapM_get_inv _ _ _ _ _ pairwise (List.getElem?_eq_getElem bounds)

/-- The model element at a slot whose raw value is known, by that value's
own abstraction. -/
theorem elem_model_of_slot {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (a : Arr) (xs : JArray α) (i : JInt) (bounds : i.toNat < xs.val.length)
    (pairwise : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val)
    (v : Val) (m : α) (slot : a.values[i.toNat]? = some v) (abs : Abs.abs (α := α) doc h v = some m) :
    xs.val[i.toNat]'bounds = m := by
  obtain ⟨w,hw,habs⟩ := array_slot_abs doc h a xs i bounds pairwise
  rw [slot] at hw
  cases hw
  rw [abs] at habs
  exact (Option.some.inj habs).symm

theorem read_elem_slot (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a : Arr) (i : JInt) (v : Val)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) (stored : s.heap.get n = some (.arr elem a))
    (slot : a.values[i.toNat]? = some v) :
    readPlace doc s (.elem p e) = some (widen v) := by
  have accepted := (typed_get doc s.heap n _ typed stored).2.2 v (List.mem_of_getElem? slot)
  rw [readPlace,array,index]
  change (do
    let value ← a.load i
    match elem with
    | .arr _ => if accepts doc s.heap elem value then some value else none
    | _ => some value) = _
  rw [array_load_slot a i v slot]
  cases elem <;> try rfl
  case arr ty =>
    cases v <;> simp_all [accepts,widen]


theorem accepted_array_element (doc : Doc) (h : Heap) (expected elem : Ty)
    (v : Val) (n : Nat) (a : Arr) (raw : v = .ref (some n))
    (stored : h.get n = some (.arr elem a))
    (accepted : accepts doc h (.arr expected) v = true) : elem = expected := by
  subst v
  simp only [accepts,stored] at accepted
  split at accepted
  · cases accepted
  · have both : (elem == expected) = true ∧ a.typeOk expected = true := by
      simpa only [Bool.and_eq_true] using accepted
    exact ty_beq_eq elem expected both.1

theorem array_slot_retype (doc : Doc) (h : Heap) (actual expected : Ty) (v : Val)
    (same : actual = expected) (accepted : accepts doc h actual v = true) :
    accepts doc h expected v = true := by rw [← same]; exact accepted

theorem array_slot_accepts (doc : Doc) (h : Heap) (n : Nat) (elem : Ty) (a : Arr)
    (i : Nat) (v : Val) (typed : h.typed doc) (stored : h.get n = some (.arr elem a))
    (slot : a.values[i]? = some v) : accepts doc h elem v = true :=
  (typed_get doc h n _ typed stored).2.2 v (List.mem_of_getElem? slot)

theorem abs_array_facts {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : JArrayRef α) (ha : Abs.abs doc h v = some model) :
    ∃ n elem a xs, ArrayFacts doc h v model n elem a xs := by
  obtain ⟨n,elem,a,xs,raw,stored,carrier,typeOk,pairwise,modelEq⟩ := abs_array_inv doc h v model ha
  exact ⟨n,elem,a,xs,⟨raw,stored,carrier,typeOk,pairwise,modelEq⟩⟩

theorem array_widen_I (doc : Doc) (h : Heap) (v : Val) (model : JInt)
    (accepted : accepts doc h .I v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .int model := by
  cases v <;> simp_all [accepts,Abs.abs,widen]

theorem array_widen_J (doc : Doc) (h : Heap) (v : Val) (model : JLong)
    (accepted : accepts doc h .J v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .long model := by
  cases v <;> simp_all [accepts,Abs.abs,widen]

theorem array_widen_Z (doc : Doc) (h : Heap) (v : Val) (model : Bool)
    (accepted : accepts doc h .Z v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .int (if model then 1 else 0) := by
  cases v <;> simp_all [accepts,Abs.abs,widen,Java.ofBool_def]

theorem array_widen_B (doc : Doc) (h : Heap) (v : Val) (model : JByte)
    (accepted : accepts doc h .B v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .int (model.signExtend 32) := by
  cases v <;> simp_all [accepts,Abs.abs,widen,Java.ofByte_def]

theorem array_widen_S (doc : Doc) (h : Heap) (v : Val) (model : JShort)
    (accepted : accepts doc h .S v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .int (model.signExtend 32) := by
  cases v <;> simp_all [accepts,Abs.abs,widen,Java.ofShort_def]

theorem array_widen_C (doc : Doc) (h : Heap) (v : Val) (model : JChar)
    (accepted : accepts doc h .C v = true) (ha : Abs.abs doc h v = some model) :
    widen v = .int (model.zeroExtend 32) := by
  cases v <;> simp_all [accepts,Abs.abs,widen,Java.ofChar_def]

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_I (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JInt)
    (xs : JArray JInt) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .I) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.int (xs.val[i.toNat]'bounds)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .I v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_I doc s.heap v _ accepted ha))

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_J (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JLong)
    (xs : JArray JLong) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .J) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.long (xs.val[i.toNat]'bounds)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .J v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_J doc s.heap v _ accepted ha))

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_Z (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef Bool)
    (xs : JArray Bool) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .Z) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.int (if xs.val[i.toNat]'bounds then 1 else 0)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .Z v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_Z doc s.heap v _ accepted ha))

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_B (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JByte)
    (xs : JArray JByte) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .B) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.int ((xs.val[i.toNat]'bounds).signExtend 32)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .B v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_B doc s.heap v _ accepted ha))

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_S (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JShort)
    (xs : JArray JShort) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .S) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.int ((xs.val[i.toNat]'bounds).signExtend 32)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .S v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_S doc s.heap v _ accepted ha))

/-- One scalar slot, independent of the caller's continuation or local context. -/
theorem read_array_C (doc : Doc) (s : St) (p : Place) (e : Ir.Expr)
    (raw : Val) (n : Nat) (elem : Ty) (a : Arr) (model : JArrayRef JChar)
    (xs : JArray JChar) (i : JInt) (view : ArrayFacts doc s.heap raw model n elem a xs)
    (same : elem = .C) (bounds : i.toNat < xs.val.length)
    (array : arrayAt s p = some (n,elem,a)) (index : evalE doc s e = some (.int i))
    (typed : s.heap.typed doc) : readPlace doc s (.elem p e) = some (.int ((xs.val[i.toNat]'bounds).zeroExtend 32)) := by
  obtain ⟨v,slot,ha⟩ := array_slot_abs doc s.heap a xs i bounds view.pairwise
  have accepted := array_slot_retype doc s.heap elem .C v same
    (array_slot_accepts doc s.heap n elem a i.toNat v typed view.stored slot)
  exact (read_elem_slot doc s p e n elem a i v array index typed view.stored slot).trans
    (congrArg some (array_widen_C doc s.heap v _ accepted ha))

theorem expr_nullcmp (doc : Doc) (s : St) (op : String) (e : Ir.Expr)
    (r : Option Nat) (b : Bool) (he : evalE doc s e = some (.ref r))
    (hc : (match op with
      | "isnull" => some (Java.isnull r) | "notnull" => some (Java.notnull r)
      | _ => none) = some b) : evalC doc s (.nullcmp op e) = some b := by
  simp only [evalC,he]
  exact hc

namespace WithCalls

theorem index_abs_eq {α : Type} [Abs α] (doc : Doc) (calls : Calls) (m : Method)
    (s : St) (p : Place) (e : Ir.Expr) (n : Nat) (elem : Ty) (a : Arr)
    (xs : JArray α) (i : JInt) (array : arrayAt s p = some (n,elem,a))
    (index : evalE doc s e = some (.int i))
    (pairwise : a.values.mapM (Abs.abs (α := α) doc s.heap) = some xs.val) :
    runStmt doc calls m s (.checkIndex p e) = (do
      Java.checkIndex (some xs) i
      return .fine (s,.normal)) := by
  rw [index_eq doc calls m s p e n elem a i array index,array_checkIndex_abs doc s.heap a xs i pairwise]

theorem nonnull_model_eq {α : Type} (doc : Doc) (calls : Calls) (m : Method)
    (s : St) (name : String) (r : Option Nat) (model : Option α)
    (lookupEq : lookup s.locals name = some (.ref r))
    (same : Java.checkNonnull r = Java.checkNonnull model) :
    runStmt doc calls m s (.checkNonnull (.local name)) = (do
      Java.checkNonnull model
      return .fine (s,.normal)) := by
  rw [nonnull_eq doc calls m s name r lookupEq,same]

end WithCalls

/-- A store keeps the array's length. The relational walk relates a model's
earlier handle of one array identity to its current contents by a chain of
these equations, one per store, or across calls by the lengths every heap
extension keeps (`ArrayFacts.length_of_domain`); no other content is compared. -/
theorem withElem_length {α : Type} (x : JArray α) (k : Nat) (v : α) :
    (x.withElem k v).val.length = x.val.length := List.length_set ..

/-- Two views of one array identity, at a heap and at its extension, have
contents of one length: every store keeps an array's length. -/
theorem ArrayFacts.length_of_domain {α : Type} [Abs α] {doc : Doc} {h h' : Heap}
    {v v' : Val} {model model' : JArrayRef α} {n : Nat} {elem elem' : Ty} {a a' : Arr}
    {xs ys : JArray α} (domain : DomainExtends h h')
    (view : ArrayFacts doc h v model n elem a xs) (view' : ArrayFacts doc h' v' model' n elem' a' ys) :
    ys.val.length = xs.val.length :=
  (mapM_length _ _ _ view'.pairwise).symm.trans
    ((domainExtends_length h h' n elem elem' a a' domain view.stored view'.stored).symm.trans
      (mapM_length _ _ _ view.pairwise))

/-- The same, for two views of one raw reference value. -/
theorem ArrayFacts.length_of_domain_raw {α : Type} [Abs α] {doc : Doc} {h h' : Heap}
    {v : Val} {model model' : JArrayRef α} {n n' : Nat} {elem elem' : Ty} {a a' : Arr}
    {xs ys : JArray α} (domain : DomainExtends h h')
    (view : ArrayFacts doc h v model n elem a xs) (view' : ArrayFacts doc h' v model' n' elem' a' ys) :
    ys.val.length = xs.val.length := by
  have same : Val.ref (some n') = Val.ref (some n) := view'.raw.symm.trans view.raw
  cases same
  exact ArrayFacts.length_of_domain domain view view'

/-- A read beside an element write reads the array before it. -/
theorem aaload_withElem_ne {α : Type} (xs : JArray (JArrayRef α)) (k : Nat) (m : JArrayRef α)
    (j : JInt) (different : j.toNat ≠ k) :
    Java.aaload (some (xs.withElem k m)) j = Java.aaload (some xs) j := by
  rw [Java.aaload_def,Java.aaload_def]
  have count : (xs.withElem k m).nElems = xs.nElems := by
    simp only [JArray.nElems,JArray.withElem,List.length_set]
  unfold JArray.loadElem
  simp only [count]
  split
  · simp only [JArray.withElem,List.getElem_set_ne (Ne.symm different)]
    rfl
  · rfl

/-- `check.index` reads only the null test and the length of its array. -/
theorem checkIndex_length {α : Type} (x y : JArray α) (i : JInt)
    (same : x.val.length = y.val.length) :
    Java.checkIndex (some x) i = Java.checkIndex (some y) i := by
  have count : x.nElems = y.nElems := same
  rw [Java.checkIndex_def,Java.checkIndex_def]
  dsimp only
  rw [count]

/-- `alen` reads only the length of its array. -/
theorem arraylength_length {α : Type} (x y : JArray α)
    (same : x.val.length = y.val.length) :
    Java.arraylength (some x) = Java.arraylength (some y) := by
  have count : x.nElems = y.nElems := same
  rw [Java.arraylength_def,Java.arraylength_def]
  dsimp only
  rw [count]

end Sem.Tv
