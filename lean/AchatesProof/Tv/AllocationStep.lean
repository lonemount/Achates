import AchatesProof.Tv.NestedForest
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.ReadOrigin
import AchatesProof.Tv.RootPath

/-! Whole-assignment allocation at an actual fresh heap identity. Successful
model allocation checks the count; heap typing supplies the counter's absence.
No model tree is used to choose an existing identity. -/
namespace Sem.Tv
open Ir

/-- The exact heap produced by one successful `Heap.alloc`. -/
def allocationHeap (h : Heap) (obj : Obj) : Heap :=
  {next := h.next + 1, objs := (h.next,obj) :: h.objs}

theorem typed_next_fresh (doc : Doc) (h : Heap) (typed : h.typed doc) :
    h.get h.next = none := by
  cases stored : h.get h.next with
  | none => rfl
  | some obj => have bound := (typed_get doc h h.next obj typed stored).1; omega

theorem typed_alloc_success (doc : Doc) (h : Heap) (obj : Obj) (typed : h.typed doc) :
    h.alloc obj = some (allocationHeap h obj,h.next) := by
  simp only [Heap.alloc,typed_next_fresh doc h typed,Option.isSome_none,Bool.false_eq_true,
    ↓reduceIte,allocationHeap]

theorem newarray_assign (doc : Doc) (s : St) (e : Ir.Expr) (elem : Ty)
    (n : JInt) (a : Arr) (typed : s.heap.typed doc)
    (count : evalE doc s e = some (.int n))
    (shape : (Ty.arr elem).arrayShape = some (elem,1))
    (checked : Java.checkNewsize n = .ok ())
    (primitive : primitiveArray elem n = some a) :
    evalAssign doc s (.newarray (.arr elem) e) =
      some ({s with heap := allocationHeap s.heap (.arr elem a)},.ref (some s.heap.next)) := by
  have checks : (pureValue (Java.checkNewsize n)).isSome = true := by rw [checked]; rfl
  simp only [evalAssign,count,Bind.bind,Option.bind,Bool.not_true,
    ↓reduceIte,allocArray,shape,List.length_singleton,List.all_cons,
    List.all_nil,checks,Bool.and_self,allocDims,List.isEmpty_nil,primitive]
  rw [typed_alloc_success doc s.heap (.arr elem a) typed]
  rfl

theorem primitive_allocArray (doc : Doc) (h : Heap) (elem : Ty) (n : JInt) (a : Arr)
    (typed : h.typed doc) (shape : (Ty.arr elem).arrayShape = some (elem,1))
    (checked : Java.checkNewsize n = .ok ()) (primitive : primitiveArray elem n = some a) :
    allocArray (.arr elem) [n] h = some (allocationHeap h (.arr elem a),h.next) := by
  have checks : (pureValue (Java.checkNewsize n)).isSome = true := by rw [checked]; rfl
  simp only [allocArray,shape,List.length_singleton,Bool.not_true,
    List.all_cons,List.all_nil,checks,Bool.and_self,
    ↓reduceIte,Bind.bind,Option.bind,allocDims,List.isEmpty_nil,primitive]
  exact typed_alloc_success doc h (.arr elem a) typed

/-- Retain a borrowed path while a new root is prepended. Reach equivalence
comes from the old root's located frame, including immutable descendants. -/
theorem RootPath.extension_cons {doc : Doc} {h h' : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} (path : RootPath doc h roots index root raw)
    (extension : HeapExtension h h') (located : Located h root.value) (fresh : LiveRoot) :
    RootPath doc h' (fresh :: roots) (index+1) root raw := by
  refine ⟨by simpa only [List.getElem?_cons_succ] using path.occurrence,?_⟩
  have frame := extension.located_frame root.value located
  have rawFrame : HeapFrame h h' (reach h raw) := fun n hn => frame n (path.reached n hn)
  intro n reached
  exact (val_reach_of_frame h h' root.value frame n).mpr
    (path.reached n ((val_reach_of_frame h h' raw rawFrame n).mp reached))

/-- A fresh array's whole reachable region was absent at the original entry. -/
theorem HeapState.allocArray_fresh {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (ty : Ty) (ns : List JInt) (root : Nat)
    (allocation : Sem.allocArray ty ns h = some (h',root)) :
    ∀ n, reach h' (.ref (some root)) n → entry.heap.get n = none := by
  have region := allocArray_freshArrays doc ty ns h h' root state.typed allocation
  have absent := (allocArray_result ty ns h h' root allocation).1
  intro n reached
  have fresh := (region.reachable root absent n reached).1
  cases old : entry.heap.get n with
  | none => rfl
  | some obj => obtain ⟨_,stored,_⟩ := state.domain n obj old; rw [fresh] at stored; cases stored

/-- A primitive array row is valid in every heap; no reference descendants
need framing for this newly allocated object. -/
structure PrimitiveArrayRow {α : Type} [Abs α] (elem : Ty) (a : Arr) (xs : JArray α) : Prop where
  carrier : carrierMatches elem (Abs.descr (α := α)).ty = true
  typeOk : a.typeOk elem = true
  pairwise : ∀ doc h, a.values.mapM (Abs.abs (α := α) doc h) = some xs.val

theorem PrimitiveArrayRow.view {α : Type} [Abs α] {elem : Ty} {a : Arr} {xs : JArray α}
    (row : PrimitiveArrayRow elem a xs) (doc : Doc) (h : Heap) (n : Nat)
    (stored : h.get n = some (.arr elem a)) :
    ArrayFacts doc h (.ref (some n)) (some xs) n elem a xs :=
  ⟨rfl,stored,row.carrier,row.typeOk,row.pairwise doc h,rfl⟩

theorem primitiveArrayRow_i (xs : JArray JInt) : PrimitiveArrayRow .I (.i xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_i (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayI n = .ok (JArray.filled n.toNat 0#32) ∧
    primitiveArray .I n = some (.i (JArray.filled n.toNat 0#32)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayI_def,primitiveArray,pureValue]

theorem primitiveArrayRow_j (xs : JArray JLong) : PrimitiveArrayRow .J (.j xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_j (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayJ n = .ok (JArray.filled n.toNat 0#64) ∧
    primitiveArray .J n = some (.j (JArray.filled n.toNat 0#64)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayJ_def,primitiveArray,pureValue]

theorem primitiveArrayRow_z (xs : JArray Bool) : PrimitiveArrayRow .Z (.z xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_z (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayZ n = .ok (JArray.filled n.toNat false) ∧
    primitiveArray .Z n = some (.z (JArray.filled n.toNat false)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayZ_def,primitiveArray,pureValue]

theorem primitiveArrayRow_b (xs : JArray JByte) : PrimitiveArrayRow .B (.b xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_b (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayB n = .ok (JArray.filled n.toNat 0#8) ∧
    primitiveArray .B n = some (.b (JArray.filled n.toNat 0#8)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayB_def,primitiveArray,pureValue]

theorem primitiveArrayRow_s (xs : JArray JShort) : PrimitiveArrayRow .S (.s xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_s (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayS n = .ok (JArray.filled n.toNat 0#16) ∧
    primitiveArray .S n = some (.s (JArray.filled n.toNat 0#16)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayS_def,primitiveArray,pureValue]

theorem primitiveArrayRow_c (xs : JArray JChar) : PrimitiveArrayRow .C (.c xs) xs := by
  refine ⟨rfl,rfl,?_⟩
  intro doc h
  simp only [Arr.values,List.mapM_map,Abs.abs,Function.comp_def]
  exact List.mapM_pure (m := Option) (f := id) |>.trans (by rw [List.map_id]; rfl)

theorem checked_newarray_c (n : JInt) (checked : Java.checkNewsize n = .ok ()) :
    Java.newarrayC n = .ok (JArray.filled n.toNat 0#16) ∧
    primitiveArray .C n = some (.c (JArray.filled n.toNat 0#16)) := by
  cases sign : n.slt 0#32 <;>
    simp_all [Java.checkNewsize_def,Java.newarrayC_def,primitiveArray,pureValue]


/-- The entry model decoder supplies these locations once. They are about
original arguments, independently of later root moves or local rebindings. -/
def OriginalArgsLocated (m : Method) (entry : Entry) : Prop :=
  ∀ a ∈ declaredArgs m entry, Located entry.heap a

/-- A stored address is not an absent one: an allocation's fresh address
differs from every address stored before it. -/
theorem stored_ne_absent {h : Heap} {n m : Nat} {obj : Obj} (stored : h.get n = some obj)
    (absent : h.get m = none) : n ≠ m := by
  intro same
  subst same
  rw [stored] at absent
  cases absent

theorem HeapState.array_readSafe {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (ty : Ty) (ns : List JInt) (root : Nat)
    (allocation : Sem.allocArray ty ns h = some (h',root)) :
    ReadSafe doc id entry h' (.ref (some root)) :=
  readSafe_fresh doc id entry h' _ (state.allocArray_fresh ty ns root allocation) state.entrySlotsLocated

theorem HeapState.array_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc m.id entry receiver h st roots) (ty : Ty) (ns : List JInt) (root : Nat)
    (allocation : Sem.allocArray ty ns h = some (h',root)) (args : OriginalArgsLocated m entry) :
    ResultOrigin doc m entry h' (.ref (some root)) :=
  resultOrigin_fresh doc m entry h' _ (fun n hn => state.allocArray_fresh ty ns root allocation n hn.1)
    args state.entrySlotsLocated

theorem HeapState.path_located {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (index : Nat) (root : LiveRoot)
    (occurrence : roots[index]? = some root) : Located h root.value :=
  state.rootsLocated root (List.mem_of_getElem? occurrence)

theorem ArrayFacts.located {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (typed : h.typed doc) : Located h raw := by
  rw [view.raw]
  exact located_of_stored doc h n (.arr elem a) typed view.stored

theorem ObjectFacts.located {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields)
    (doc : Doc) (typed : h.typed doc) : Located h raw := by
  rw [view.raw]
  exact located_of_stored doc h n (.obj cls fields) typed view.stored

/-- A view's location stated at its canonical identity. -/
theorem ArrayFacts.located_ref {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (typed : h.typed doc) :
    Located h (.ref (some n)) :=
  located_of_stored doc h n (.arr elem a) typed view.stored

theorem ObjectFacts.located_ref {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields)
    (doc : Doc) (typed : h.typed doc) : Located h (.ref (some n)) :=
  located_of_stored doc h n (.obj cls fields) typed view.stored

theorem RootPath.located {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} (path : RootPath doc h roots index root raw)
    (located : Located h root.value) : Located h raw := fun n reached => located n (path.reached n reached)

theorem HeapState.extension_slots {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (extension : HeapExtension h h')
    (back : ∀ n, slotReach doc id h st n → slotReach doc id entry.heap entry.statics n) :
    ∀ n, slotReach doc id h' st n → slotReach doc id entry.heap entry.statics n := by
  have frame : HeapFrame h h' (slotReach doc id h st) := by
    intro n reached
    obtain ⟨obj,stored⟩ := state.slotsLocated n reached
    exact (extension n obj stored).trans stored.symm
  intro n reached
  exact back n ((slotReach_frame doc id h h' st frame n).mp reached)

theorem ResultOrigin.frame {doc : Doc} {m : Method} {e : Entry} {h h' : Heap} {v : Val}
    (origin : ResultOrigin doc m e h v) (frame : HeapFrame h h' (reach h v)) :
    ResultOrigin doc m e h' v :=
  origin.fp_back (fun n footprint => (fp_of_frame doc h h' v frame n).mp footprint)

/-- Domain growth and the already checked post-forest suffice to retain the
locations needed by a later allocator, including after a scalar store. -/
theorem HeapState.transport {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (typed : h'.typed doc)
    (domain : DomainExtends h h') (forest : Forest doc id entry receiver h' st roots) :
    HeapState doc id entry receiver h' st roots := by
  refine ⟨forest,typed,domainExtends_trans entry.heap h h' state.domain domain,?_,?_,state.entrySlotsLocated⟩
  · intro root member
    exact located_of_domain doc h h' root.value typed domain (state.rootsLocated root member)
  · rintro n ⟨k,member,v,stored,reached⟩
    have located : Located h v := fun x hx => state.slotsLocated x ⟨k,member,v,stored,hx⟩
    exact located_of_domain doc h h' v typed domain located n reached

theorem HeapState.restrict {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots kept : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (sublist : kept.Sublist roots) :
    HeapState doc id entry receiver h st kept :=
  ⟨state.forest.restrict sublist,state.typed,state.domain,
    fun root member => state.rootsLocated root (sublist.subset member),state.slotsLocated,state.entrySlotsLocated⟩

theorem RootPath.reindex {doc : Doc} {h : Heap} {roots kept : List LiveRoot}
    {index next : Nat} {root : LiveRoot} {raw : Val} (path : RootPath doc h roots index root raw)
    (occurrence : kept[next]? = some root) : RootPath doc h kept next root raw :=
  ⟨occurrence,path.reached⟩

end Sem.Tv
