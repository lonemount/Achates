import AchatesProof.Tv.AccessInvariant
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.FieldStore
import AchatesProof.Tv.ReadView
import AchatesProof.Tv.StoreFrame

/-! A callee that stores no reference keeps every reference cell: an array
whose elements are references keeps its storage, an object its reference
fields; every array also keeps its element tag and its length. The fact is proved over the callee's closed method graph by the
executor invariant, one obligation per effect: an allocation only adds cells,
a store of a value that is surely scalar writes no reference cell, and calls
compose. A caller uses it to keep the identity of a row it holds across a
call that writes the row's root. -/
namespace Sem.Tv
open Ir

/-- Reference cells of `before` keep their references in `after`; every array
keeps its element tag and length. -/
def CellsKept (before after : Heap) : Prop :=
  (∀ n e a, before.get n = some (.arr e a) → ∃ a', after.get n = some (.arr e a') ∧
    a'.values.length = a.values.length ∧ ∀ xs, a = .refs xs → a' = .refs xs) ∧
  (∀ n cls fs, before.get n = some (.obj cls fs) → ∃ fs', after.get n = some (.obj cls fs') ∧
    ∀ k r, lookup fs k = some (.ref r) → lookup fs' k = some (.ref r))

theorem cellsKept_refl (h : Heap) : CellsKept h h :=
  ⟨fun _ _ a ho => ⟨a,ho,rfl,fun _ hx => hx⟩,fun _ _ fs ho => ⟨fs,ho,fun _ _ hk => hk⟩⟩

theorem CellsKept.trans {a b c : Heap} (hab : CellsKept a b) (hbc : CellsKept b c) : CellsKept a c := by
  refine ⟨?_,?_⟩
  · intro n e x ho
    obtain ⟨x1,h1,l1,r1⟩ := hab.1 n e x ho
    obtain ⟨x2,h2,l2,r2⟩ := hbc.1 n e x1 h1
    exact ⟨x2,h2,l2.trans l1,fun xs hx => r2 xs (r1 xs hx)⟩
  intro n cls fs ho
  obtain ⟨fs',h1,k1⟩ := hab.2 n cls fs ho
  obtain ⟨fs'',h2,k2⟩ := hbc.2 n cls fs' h1
  exact ⟨fs'',h2,fun k r hk => k2 k r (k1 k r hk)⟩

theorem cellsKept_of_extension {h h' : Heap} (ext : HeapExtension h h') : CellsKept h h' :=
  ⟨fun n _ a ho => ⟨a,ext n _ ho,rfl,fun _ hx => hx⟩,fun n _ fs ho => ⟨fs,ext n _ ho,fun _ _ hk => hk⟩⟩

theorem storeElem_pure_length {α : Type} (arr : JArray α) (i : JInt) (x : α) (out : JArray α)
    (h : pureValue (JArray.storeElem (some arr) i x) = some out) : out.val.length = arr.val.length := by
  by_cases hb : i.toNat < arr.nElems
  · rw [AchatesProof.Array.storeElem_ok arr i x hb] at h
    cases h
    exact withElem_length ..
  · rw [AchatesProof.Array.storeElem_oob arr i x hb] at h
    cases h

/-- An element store keeps the array's length. -/
theorem Arr.store_length (a : Arr) (i : JInt) (v : Val) (out : Arr) (h : a.store i v = some out) :
    out.values.length = a.values.length := by
  cases a <;> cases v <;> simp only [Arr.store] at h <;> try cases h
  all_goals first
    | (obtain ⟨y,hy,rfl⟩ := Option.map_eq_some_iff.mp h
       first
        | rw [Java.iastore_def] at hy | rw [Java.lastore_def] at hy | rw [Java.zastore_def] at hy
        | rw [Java.bastore_def] at hy | rw [Java.sastore_def] at hy | rw [Java.castore_def] at hy
       simp only [Arr.values,List.length_map]
       exact storeElem_pure_length _ _ _ _ hy)
    | (obtain ⟨_,_,h⟩ := Option.bind_eq_some_iff.mp h
       cases h
       simp only [Arr.values,List.length_map]
       exact withElem_length ..)

/-- Reference storage takes references only. -/
theorem arr_store_refs_scalar (xs : JArray (Option Nat)) (i : JInt) (v : Val) (out : Arr)
    (scalar : scalarValue v = true) (hw : (Arr.refs xs).store i v = some out) : False := by
  cases v <;> simp_all [Arr.store,scalarValue]

/-- An array tagged with a reference type has reference storage. -/
theorem refs_of_typeOk (a : Arr) (e : Ty) (typeOk : a.typeOk e = true) (ref : e.isRef = true) :
    ∃ xs, a = .refs xs := by
  cases a <;> cases e <;> simp_all [Arr.typeOk,Ty.isRef]

theorem fieldWrite_ref_scalar (ty : Ty) (r : Option Nat) (v out : Val) (scalar : scalarValue v = true)
    (hw : fieldWrite ty (.ref r) v = some out) : False := by
  cases ty <;> cases v <;> simp_all [fieldWrite,scalarValue]

/-- A successful store of a scalar keeps every reference cell. -/
theorem storePlace_cellsKept (doc : Doc) (s after : St) (p : Place) (v : Val)
    (hs : storePlace doc s p v = some after) (scalar : scalarValue v = true) :
    CellsKept s.heap after.heap := by
  cases p <;> try cases hs
  case elem base index =>
    obtain ⟨⟨n,ty,a⟩,ha,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨iv,_,hs⟩ := Option.bind_eq_some_iff.mp hs
    cases iv with
    | int i =>
      obtain ⟨_,_,_,ho⟩ := arrayAt_inv s base n ty a ha
      have finish : ∀ out, a.store i v = some out → CellsKept s.heap (s.heap.set n (.arr ty out)) := by
        intro out hw
        constructor
        · intro m e x hm
          by_cases same : m = n
          · subst same
            rw [ho] at hm
            cases hm
            refine ⟨out,heap_get_set_same s.heap m _ _ ho,Arr.store_length a i v out hw,?_⟩
            intro xs hx
            subst hx
            exact False.elim (arr_store_refs_scalar xs i v out scalar hw)
          · refine ⟨x,?_,rfl,fun _ hx => hx⟩
            rw [heap_get_set]
            simp only [beq_iff_eq,same,↓reduceIte]
            exact hm
        · intro m cls fs hm
          by_cases same : m = n
          · subst same
            rw [ho] at hm
            cases hm
          · refine ⟨fs,?_,fun _ _ hk => hk⟩
            rw [heap_get_set]
            simp only [beq_iff_eq,same,↓reduceIte]
            exact hm
      cases ty with
      | arr elem =>
        dsimp only at hs
        split at hs
        · cases hs
        · obtain ⟨out,hw,hs⟩ := Option.bind_eq_some_iff.mp hs
          cases hs
          exact finish out hw
      | _ =>
        obtain ⟨out,hw,hs⟩ := Option.bind_eq_some_iff.mp hs
        cases hs
        exact finish out hw
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases hs
  case field base cls name =>
    obtain ⟨⟨n,actual,fields,f,old⟩,ho,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨value,hw,hs⟩ := Option.bind_eq_some_iff.mp hs
    split at hs
    · cases hs
    · cases hs
      obtain ⟨_,_,_,hobj,hold⟩ := objectField_inv doc s base cls name n actual fields f old ho
      constructor
      · intro m e x hm
        by_cases same : m = n
        · subst same
          rw [hobj] at hm
          cases hm
        · refine ⟨x,?_,rfl,fun _ hx => hx⟩
          rw [heap_get_set]
          simp only [beq_iff_eq,same,↓reduceIte]
          exact hm
      · intro m c fs hm
        by_cases same : m = n
        · subst same
          rw [hobj] at hm
          cases hm
          refine ⟨replaceField fields (cls,name) value,?_,?_⟩
          · simpa only [replaceField] using heap_get_set_same s.heap m _ _ hobj
          · intro k r hk
            rw [lookup_replaceField]
            by_cases hkey : k = (cls,name)
            · subst hkey
              rw [hold] at hk
              cases hk
              exact False.elim (fieldWrite_ref_scalar f.ty r v value scalar hw)
            · simp only [beq_iff_eq,hkey,↓reduceIte]
              exact hk
        · refine ⟨fs,?_,fun _ _ hk => hk⟩
          rw [heap_get_set]
          simp only [beq_iff_eq,same,↓reduceIte]
          exact hm

/-- A kept object's reference field holds the same reference after. -/
theorem CellsKept.field {h h' : Heap} (kept : CellsKept h h') {n : Nat} {cls cls' : String}
    {fs fs' : List (InstanceKey × Val)} (before : h.get n = some (.obj cls fs))
    (after : h'.get n = some (.obj cls' fs')) {k : InstanceKey} {r : Option Nat}
    (slot : lookup fs k = some (.ref r)) : lookup fs' k = some (.ref r) := by
  obtain ⟨fs'',stored,refs⟩ := kept.2 n cls fs before
  rw [after] at stored
  cases stored
  exact refs k r slot

/-- A kept array of references has the same storage after. -/
theorem CellsKept.storage {h h' : Heap} (kept : CellsKept h h') {n : Nat} {e e' : Ty}
    {xs : JArray (Option Nat)} {a' : Arr} (before : h.get n = some (.arr e (.refs xs)))
    (after : h'.get n = some (.arr e' a')) : a' = .refs xs := by
  obtain ⟨_,stored,_,refs⟩ := kept.1 n e _ before
  rw [after] at stored
  cases stored
  exact refs xs rfl

/-- Two views of one array value across kept cells have one element tag. -/
theorem ArrayFacts.kept_tag {α β : Type} [Abs α] [Abs β] {doc : Doc} {h h' : Heap} (kept : CellsKept h h')
    {v v' : Val} {model : JArrayRef α} {model' : JArrayRef β} {n n' : Nat} {e e' : Ty} {a a' : Arr}
    {xs : JArray α} {xs' : JArray β} (before : ArrayFacts doc h v model n e a xs)
    (after : ArrayFacts doc h' v' model' n' e' a' xs') (same : v = v') : e' = e := by
  have address : n = n' := Option.some.inj (Val.ref.inj (before.raw.symm.trans (same.trans after.raw)))
  subst address
  obtain ⟨_,stored,_,_⟩ := kept.1 n e a before.stored
  rw [after.stored] at stored
  cases stored
  rfl

/-- Two views of one array value across kept cells have contents of one length. -/
theorem ArrayFacts.kept_length {α β : Type} [Abs α] [Abs β] {doc : Doc} {h h' : Heap} (kept : CellsKept h h')
    {v v' : Val} {model : JArrayRef α} {model' : JArrayRef β} {n n' : Nat} {e e' : Ty} {a a' : Arr}
    {xs : JArray α} {xs' : JArray β} (before : ArrayFacts doc h v model n e a xs)
    (after : ArrayFacts doc h' v' model' n' e' a' xs') (same : v = v') : xs'.val.length = xs.val.length := by
  have address : n = n' := Option.some.inj (Val.ref.inj (before.raw.symm.trans (same.trans after.raw)))
  subst address
  obtain ⟨_,stored,length,_⟩ := kept.1 n e a before.stored
  rw [after.stored] at stored
  cases stored
  exact (mapM_length _ _ _ after.pairwise).symm.trans (length.trans (mapM_length _ _ _ before.pairwise))

/-- A row's array view found under another raw spelling of the same address. -/
theorem ArrayFacts.at_same {α : Type} [Abs α] {doc : Doc} {h : Heap} {w v : Val}
    {model : JArrayRef α} {n m : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h w model n elem a xs) (hw : w = .ref (some m)) (hv : v = .ref (some m)) :
    ArrayFacts doc h v model m elem a xs := by
  have same : n = m := Option.some.inj (Val.ref.inj (view.raw.symm.trans hw))
  subst same
  exact view.reraw hv

/-- An object's view found under another raw spelling of the same address. -/
theorem ObjectFacts.at_same {h : Heap} {w v : Val} {cls : String} {n m : Nat} {fs : List (InstanceKey × Val)}
    (view : ObjectFacts h w cls n fs) (hw : w = .ref (some m)) (hv : v = .ref (some m)) :
    ObjectFacts h v cls m fs := by
  have same : n = m := Option.some.inj (Val.ref.inj (view.raw.symm.trans hw))
  subst same
  exact ⟨hv,view.stored⟩

/-- A slot of an array of references keeps its value across a call that keeps
every reference cell: the post-call storage at that address is the pre-call
one. The two views name the same value, each by its own address variable. -/
theorem slot_after_kept {α β : Type} [Abs α] [Abs β] {doc : Doc} {h h' : Heap} (kept : CellsKept h h')
    {v v' : Val} {model : JArrayRef α} {model' : JArrayRef β} {n n' : Nat} {e e' : Ty} {a a' : Arr}
    {xs : JArray α} {xs' : JArray β} (before : ArrayFacts doc h v model n e a xs)
    (after : ArrayFacts doc h' v' model' n' e' a' xs') (same : v = v') (ref : e.isRef = true)
    {i : Nat} {child : Val} (slot : a.values[i]? = some child) : a'.values[i]? = some child := by
  have address : n = n' := Option.some.inj (Val.ref.inj (before.raw.symm.trans (same.trans after.raw)))
  subst address
  obtain ⟨refs,storage⟩ := refs_of_typeOk a e before.typeOk ref
  subst storage
  rw [CellsKept.storage kept before.stored after.stored]
  exact slot

/-- A reference field keeps its value across a call that keeps every
reference cell. -/
theorem field_after_kept {h h' : Heap} (kept : CellsKept h h') {v v' : Val} {cls cls' : String} {n n' : Nat}
    {fs fs' : List (InstanceKey × Val)} (before : ObjectFacts h v cls n fs)
    (after : ObjectFacts h' v' cls' n' fs') (same : v = v') {k : InstanceKey} {child : Val} {r : Option Nat}
    (slot : lookup fs k = some child) (ref : child = .ref r) : lookup fs' k = some child := by
  have address : n = n' := Option.some.inj (Val.ref.inj (before.raw.symm.trans (same.trans after.raw)))
  subst address ref
  exact CellsKept.field kept before.stored after.stored slot

/-- An expression whose value is a scalar whenever it has one: an int or long
constant, an operator, a conversion or an array length. -/
def surelyScalar : Ir.Expr → Bool
  | .const .I _ | .const .J _ | .unop _ _ | .binop _ _ _ | .conv _ _ | .alen _ => true
  | _ => false

theorem evalUnop_scalar (op : String) (a r : Val) (h : evalUnop op a = some r) : scalarValue r = true := by
  unfold evalUnop at h
  split at h <;> cases h <;> rfl

theorem evalBinop_scalar (op : String) (a b r : Val) (h : evalBinop op a b = some r) : scalarValue r = true := by
  unfold evalBinop at h
  split at h <;> first
    | (cases h; rfl)
    | (obtain ⟨_,_,h⟩ := Option.map_eq_some_iff.mp h; cases h; rfl)
    | cases h

theorem evalConv_scalar (op : String) (a r : Val) (h : evalConv op a = some r) : scalarValue r = true := by
  unfold evalConv at h
  split at h <;> first
    | (cases h; rfl)
    | (obtain ⟨_,_,h⟩ := Option.map_eq_some_iff.mp h; cases h; rfl)
    | cases h

theorem evalE_scalar (doc : Doc) (s : St) (e : Ir.Expr) (v : Val) (sure : surelyScalar e = true)
    (h : evalE doc s e = some v) : scalarValue v = true := by
  cases e with
  | const t lit =>
    cases t <;> simp only [surelyScalar,Bool.false_eq_true] at sure
    all_goals
      simp only [evalE,evalConst,Option.map_eq_some_iff] at h
      obtain ⟨_,_,h⟩ := h
      cases h
      rfl
  | unop op a =>
    simp only [evalE] at h
    obtain ⟨x,_,h⟩ := Option.bind_eq_some_iff.mp h
    exact evalUnop_scalar op x v h
  | binop op a b =>
    simp only [evalE] at h
    obtain ⟨x,_,h⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨y,_,h⟩ := Option.bind_eq_some_iff.mp h
    exact evalBinop_scalar op x y v h
  | conv op a =>
    simp only [evalE] at h
    obtain ⟨x,_,h⟩ := Option.bind_eq_some_iff.mp h
    exact evalConv_scalar op x v h
  | alen p =>
    simp only [evalE] at h
    obtain ⟨_,_,h⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,_,h⟩ := Option.map_eq_some_iff.mp h
    cases h
    rfl
  | _ => simp only [surelyScalar,Bool.false_eq_true] at sure

/-- The invariant: every reference cell of the original heap is kept. -/
def CellsInv (original : Heap) (_ : Method) (s : St) : Prop := CellsKept original s.heap

def CellsReturn (_ : Method) (_ : Heap) (_ : Statics) (_ : Option Val) : Prop := True

theorem cells_assign_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (name : String) (e : Ir.Expr) (narrow : Bool) (hn : callNode (.assign name e narrow) = none) :
    InvariantStmt doc covered (CellsInv original) CellsReturn m (.assign name e narrow) :=
  .assign name e narrow hn fun s state after v he => by
    obtain ⟨_,_,ext,_,_⟩ := evalAssign_avoids doc s after (fun _ => False)
      (fun _ _ _ _ _ hs => hs) (fun _ hs => False.elim hs) e v (fun _ _ _ _ _ _ _ _ hs => hs) he
    exact CellsKept.trans state (cellsKept_of_extension ext)

theorem cells_store_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (p : Place) (e : Ir.Expr) (sure : surelyScalar e = true) :
    InvariantStmt doc covered (CellsInv original) CellsReturn m (.store p e) :=
  .store p e fun s state v after he hs =>
    CellsKept.trans state (storePlace_cellsKept doc s after p v hs (evalE_scalar doc s e v sure he))

theorem cells_ret_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (e : Option Ir.Expr) : InvariantStmt doc covered (CellsInv original) CellsReturn m (.ret e) :=
  .ret e fun _ _ _ _ => True.intro

theorem cells_call_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (callee : Method) (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee) :
    InvariantStmt doc covered (CellsInv original) CellsReturn m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start _ he => by
      have heap := (callEntry_heap doc s start callee vs he).1
      show CellsKept original start.heap
      rw [heap]
      exact state)
    (fun s _ locals heap statics value after _ => by
      intro next completion h
      have hf : finishCall s {s with heap,statics} destination value = .fine (next,completion) :=
        JResult.ok.inj h
      obtain ⟨hh,_,hc,_⟩ := finishCall_avoids s {s with heap,statics} next (fun _ => False)
        destination value completion (fun _ _ _ _ _ hs => hs) (fun _ _ _ _ hs => hs) hf
      subst completion
      refine ⟨?_,True.intro⟩
      show CellsKept original next.heap
      rw [hh]
      exact after)

/-- A successful run of a method whose closed graph has the certificate keeps
every reference cell of its entry heap. -/
theorem cells_run_kept (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (cert : ∀ m, covered m → InvariantMethod doc covered (CellsInv entry.heap) CellsReturn m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    CellsKept entry.heap heap := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    obtain ⟨⟨_,state⟩,_⟩ := executor_method_invariant doc covered (CellsInv entry.heap) CellsReturn cert m
      ⟨locals,entry.heap,entry.statics⟩ hc (cellsKept_refl entry.heap) heap statics value run
    exact state

/-! A callee that stores into no array keeps every array cell. A caller uses
it to keep its view of a scalar array across a call that may reach it. -/

/-- Array cells of `before` keep their storage in `after`. -/
def ArraysKept (before after : Heap) : Prop :=
  ∀ n e a, before.get n = some (.arr e a) → after.get n = some (.arr e a)

theorem arraysKept_refl (h : Heap) : ArraysKept h h := fun _ _ _ ho => ho

theorem ArraysKept.trans {a b c : Heap} (hab : ArraysKept a b) (hbc : ArraysKept b c) : ArraysKept a c :=
  fun n e x ho => hbc n e x (hab n e x ho)

theorem arraysKept_of_extension {h h' : Heap} (ext : HeapExtension h h') : ArraysKept h h' :=
  fun n _ _ ho => ext n _ ho

/-- A successful field store writes an object cell only. -/
theorem storeField_arraysKept (doc : Doc) (s after : St) (base : Place) (cls name : String) (v : Val)
    (hs : storePlace doc s (.field base cls name) v = some after) : ArraysKept s.heap after.heap := by
  obtain ⟨⟨n,actual,fields,f,old⟩,ho,hs⟩ := Option.bind_eq_some_iff.mp hs
  obtain ⟨value,_,hs⟩ := Option.bind_eq_some_iff.mp hs
  split at hs
  · cases hs
  · cases hs
    obtain ⟨_,_,_,hobj,_⟩ := objectField_inv doc s base cls name n actual fields f old ho
    intro m e x hm
    by_cases same : m = n
    · subst same
      rw [hobj] at hm
      cases hm
    · rw [heap_get_set]
      simp only [beq_iff_eq,same,↓reduceIte]
      exact hm

def ArraysInv (original : Heap) (_ : Method) (s : St) : Prop := ArraysKept original s.heap

theorem arrays_assign_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (name : String) (e : Ir.Expr) (narrow : Bool) (hn : callNode (.assign name e narrow) = none) :
    InvariantStmt doc covered (ArraysInv original) CellsReturn m (.assign name e narrow) :=
  .assign name e narrow hn fun s state after v he => by
    obtain ⟨_,_,ext,_,_⟩ := evalAssign_avoids doc s after (fun _ => False)
      (fun _ _ _ _ _ hs => hs) (fun _ hs => False.elim hs) e v (fun _ _ _ _ _ _ _ _ hs => hs) he
    exact ArraysKept.trans state (arraysKept_of_extension ext)

theorem arrays_store_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (base : Place) (cls name : String) (e : Ir.Expr) :
    InvariantStmt doc covered (ArraysInv original) CellsReturn m (.store (.field base cls name) e) :=
  .store (.field base cls name) e fun s state v after _ hs =>
    ArraysKept.trans state (storeField_arraysKept doc s after base cls name v hs)

theorem arrays_ret_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (e : Option Ir.Expr) : InvariantStmt doc covered (ArraysInv original) CellsReturn m (.ret e) :=
  .ret e fun _ _ _ _ => True.intro

theorem arrays_call_stmt (doc : Doc) (original : Heap) (covered : Method → Prop) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (callee : Method) (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee) :
    InvariantStmt doc covered (ArraysInv original) CellsReturn m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start _ he => by
      have heap := (callEntry_heap doc s start callee vs he).1
      show ArraysKept original start.heap
      rw [heap]
      exact state)
    (fun s _ locals heap statics value after _ => by
      intro next completion h
      have hf : finishCall s {s with heap,statics} destination value = .fine (next,completion) :=
        JResult.ok.inj h
      obtain ⟨hh,_,hc,_⟩ := finishCall_avoids s {s with heap,statics} next (fun _ => False)
        destination value completion (fun _ _ _ _ _ hs => hs) (fun _ _ _ _ hs => hs) hf
      subst completion
      refine ⟨?_,True.intro⟩
      show ArraysKept original next.heap
      rw [hh]
      exact after)

/-- A successful run of a method whose closed graph has the certificate keeps
every array cell of its entry heap. -/
theorem arrays_run_kept (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (cert : ∀ m, covered m → InvariantMethod doc covered (ArraysInv entry.heap) CellsReturn m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    ArraysKept entry.heap heap := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    obtain ⟨⟨_,state⟩,_⟩ := executor_method_invariant doc covered (ArraysInv entry.heap) CellsReturn cert m
      ⟨locals,entry.heap,entry.statics⟩ hc (arraysKept_refl entry.heap) heap statics value run
    exact state

/-- A view of a scalar array holds after a heap that keeps every array cell. -/
theorem ArrayFacts.arrays_kept {α : Type} [Abs α] (law : AbsFrame α) {doc : Doc} {h h' : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (kept : ArraysKept h h') (scalar : ScalarArray a) :
    ArrayFacts doc h' raw model n elem a xs := by
  apply view.frame law doc h h' raw model n elem a xs
  intro x hx
  rw [view.raw] at hx
  have same := scalarArray_reach h n elem a view.stored scalar x hx
  subst same
  rw [kept x elem a view.stored,view.stored]

end Sem.Tv
