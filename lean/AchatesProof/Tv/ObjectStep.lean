import AchatesProof.Tv.AllocationStep
import AchatesProof.Tv.AccessAllocation

/-! Zero-initialized object allocation. The finite field certificate retains
declaring keys and checks every default against its descriptor. A new object
is ready only as a building root; its immediate reference placeholders do
not justify using it as an initialized ordinary object. -/
namespace Sem.Tv
open Ir

theorem zero_accepts (doc : Doc) (h : Heap) (ty : Ty) (v : Val)
    (hv : zero doc ty = some v) : accepts doc h ty v = true := by
  cases ty <;> simp only [zero] at hv <;> try (cases hv <;> rfl)
  case arr elem =>
    split at hv
    · cases hv
      cases shape : (Ty.arr elem).arrayShape <;> simp_all [accepts]
    · cases hv
  case cls cls =>
    split at hv
    · rename_i check
      cases hv
      cases found : findClass doc cls <;> cases chain : classChain doc cls <;>
        simp_all [accepts]
    · cases hv

/-- A finite certificate, built in declaration order. Duplicate declaring
keys are refused instead of letting first-match lookup hide a field. -/
inductive ZeroFields (doc : Doc) :
    List (InstanceKey × Field) → List (InstanceKey × Val) → Prop
  | nil : ZeroFields doc [] []
  | cons (key : InstanceKey) (field : Field) (value : Val)
      {decls : List (InstanceKey × Field)} {fields : List (InstanceKey × Val)}
      (zero : Sem.zero doc field.ty = some value)
      (unique : key ∉ decls.map Prod.fst) (tail : ZeroFields doc decls fields) :
      ZeroFields doc ((key,field)::decls) ((key,value)::fields)

theorem ZeroFields.keys {doc : Doc} {decls : List (InstanceKey × Field)}
    {fields : List (InstanceKey × Val)} (rows : ZeroFields doc decls fields) :
    fields.map Prod.fst = decls.map Prod.fst := by
  induction rows with
  | nil => rfl
  | cons key field value hz unique tail ih => simpa only [List.map_cons] using congrArg (key :: ·) ih

theorem ZeroFields.lookup {doc : Doc} {decls : List (InstanceKey × Field)}
    {fields : List (InstanceKey × Val)} (rows : ZeroFields doc decls fields) :
    ∀ key field, (key,field) ∈ decls →
      ∃ value, Sem.lookup fields key = some value ∧ zero doc field.ty = some value := by
  induction rows with
  | nil => intro key field member; cases member
  | cons key field value hz unique tail ih =>
    intro selected descriptor member
    rcases List.mem_cons.mp member with eq | member
    · cases eq
      exact ⟨value,by simp [Sem.lookup],hz⟩
    · obtain ⟨v,hv,hzero⟩ := ih selected descriptor member
      have different : key ≠ selected := by
        intro same
        exact unique (same ▸ List.mem_map.mpr ⟨(selected,descriptor),member,rfl⟩)
      exact ⟨v,by simpa only [Sem.lookup,List.find?_cons,beq_eq_false_iff_ne.mpr different,
        Bool.false_eq_true,ite_false] using hv,hzero⟩

theorem ZeroFields.values {doc : Doc} {decls : List (InstanceKey × Field)}
    {fields : List (InstanceKey × Val)} (rows : ZeroFields doc decls fields) :
    decls.mapM (fun kv => do
      let value ← zero doc kv.2.ty
      pure (kv.1,value)) = some fields := by
  induction rows with
  | nil => rfl
  | @cons key field value ds vs hz unique tail ih =>
    rw [List.mapM_cons]
    simp only [hz]
    change ((ds.mapM (fun (kv : InstanceKey × Field) => do let x ← zero doc kv.2.ty; pure (kv.1,x))).bind
      fun tail => some ((key,value)::tail)) = some ((key,value)::vs)
    rw [ih]
    rfl

theorem ZeroFields.typed {doc : Doc} {decls : List (InstanceKey × Field)}
    {fields : List (InstanceKey × Val)} (rows : ZeroFields doc decls fields)
    (cls : String) (selected : fieldsOf doc cls = some decls) (h : Heap) :
    ObjectTyped doc h (.obj cls fields) := by
  apply Or.inl
  refine ⟨decls,selected,rows.keys,?_⟩
  intro key field member
  obtain ⟨v,hv,hzero⟩ := rows.lookup key field member
  exact ⟨v,hv,zero_accepts doc h field.ty v hzero⟩

theorem ZeroFields.leaf {doc : Doc} {decls : List (InstanceKey × Field)}
    {fields : List (InstanceKey × Val)} (rows : ZeroFields doc decls fields) (cls : String) :
    LeafObject (.obj cls fields) := by
  induction rows with
  | nil => intro key n stored; cases stored
  | cons key field value hz unique tail ih =>
    intro selected n stored
    simp only [Sem.lookup,List.find?_cons] at stored
    split at stored
    · simp only [Option.map_some,Option.some.injEq] at stored
      exact zero_not_nonnull doc field.ty n (hz.trans (congrArg some stored))
    · exact ih selected n stored

theorem object_allocate (doc : Doc) (cls : String) (c : Class)
    (decls : List (InstanceKey × Field)) (fields : List (InstanceKey × Val))
    (found : findClass doc cls = some c) (kind : (c.kind != "final" && c.kind != "class") = false)
    (selected : fieldsOf doc cls = some decls) (rows : ZeroFields doc decls fields)
    (h : Heap) (typed : h.typed doc) :
    allocObject doc cls h = some (allocationHeap h (.obj cls fields),h.next) := by
  unfold allocObject
  rw [found]
  change (if (c.kind != "final" && c.kind != "class") = true then none else _) = _
  rw [kind]
  change ((fieldsOf doc cls).bind _) = _
  rw [selected]
  change ((decls.mapM (fun (kv : InstanceKey × Field) => do let v ← zero doc kv.2.ty; pure (kv.1,v))).bind
    fun fs => h.alloc (.obj cls fs)) = _
  rw [rows.values]
  change h.alloc (.obj cls fields) = _
  exact typed_alloc_success doc h (.obj cls fields) typed

theorem object_assign (doc : Doc) (s : St) (cls : String) (h : Heap) (root : Nat)
    (allocated : allocObject doc cls s.heap = some (h,root)) :
    evalAssign doc s (.new cls) = some ({s with heap := h},.ref (some root)) := by
  simp only [evalAssign,allocated,Bind.bind,Option.bind]
  rfl

theorem HeapState.object_allocation {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots)
    (cls : String) (decls : List (InstanceKey × Field)) (fields : List (InstanceKey × Val))
    (selected : fieldsOf doc cls = some decls) (rows : ZeroFields doc decls fields) :
    HeapState doc id entry receiver (allocationHeap h (.obj cls fields)) st
      (⟨.ref (some h.next),false,true⟩ :: roots) := by
  have allocated := typed_alloc_success doc h (.obj cls fields) state.typed
  have stored := heap_alloc_get h _ (.obj cls fields) h.next allocated
  exact state.alloc_leaf (.obj cls fields) h.next _ allocated (rows.typed cls selected _)
    rfl (rows.leaf cls) (allocated_object_ready doc _ h.next cls fields stored (rows.leaf cls))

theorem heap_alloc_extension (h h' : Heap) (obj : Obj) (root : Nat)
    (allocated : h.alloc obj = some (h',root)) : HeapExtension h h' := by
  intro n old stored
  have different : n ≠ root := by
    intro same
    subst n
    rw [heap_alloc_fresh h h' obj root allocated] at stored
    cases stored
  exact (heap_alloc_frame h h' obj root allocated n different).trans stored

theorem HeapState.allocObject_fresh {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (cls : String) (root : Nat)
    (allocated : allocObject doc cls h = some (h',root)) :
    ∀ n, reach h' (.ref (some root)) n → entry.heap.get n = none := by
  obtain ⟨fields,allocation,leaf⟩ := allocObject_leaf doc cls h h' root allocated
  intro n reached
  have same := leaf_reach h' root n (.obj cls fields) (heap_alloc_get h h' _ root allocation) leaf reached
  subst n
  cases old : entry.heap.get root with
  | none => rfl
  | some obj =>
    obtain ⟨_,stored,_⟩ := state.domain root obj old
    rw [heap_alloc_fresh h h' (.obj cls fields) root allocation] at stored
    cases stored

theorem HeapState.object_readSafe {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (cls : String) (root : Nat)
    (allocated : allocObject doc cls h = some (h',root)) :
    ReadSafe doc id entry h' (.ref (some root)) :=
  readSafe_fresh doc id entry h' _ (state.allocObject_fresh cls root allocated) state.entrySlotsLocated

theorem HeapState.object_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc m.id entry receiver h st roots) (cls : String) (root : Nat)
    (allocated : allocObject doc cls h = some (h',root)) (args : OriginalArgsLocated m entry) :
    ResultOrigin doc m entry h' (.ref (some root)) :=
  resultOrigin_fresh doc m entry h' _ (fun n reached => state.allocObject_fresh cls root allocated n reached.1)
    args state.entrySlotsLocated

end Sem.Tv
