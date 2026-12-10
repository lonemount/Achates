import AchatesProof.Tv.NestedTables
namespace Sem.Tv.NestedRead
open Ir

structure State (doc : Doc) (original : Heap) (scope : Nat → Prop) (names arrays : List String)
    (types : String → Option Ty) (s : St) : Prop where
  read : ReadState original scope names arrays s
  tables : TableLocals doc s.heap types s.locals

theorem table_source_tracked (types : String → Option Ty) (name : String) (ty : Ty) (e : Ir.Expr)
    (selected : types name = some ty) (source : TableSource types ty e) :
    ∀ t, types name = some t → TableSource types t e := by
  intro t member
  have same := Option.some.inj (selected.symm.trans member)
  exact same ▸ source

theorem table_source_untracked (types : String → Option Ty) (name : String) (e : Ir.Expr)
    (selected : types name = none) : ∀ ty, types name = some ty → TableSource types ty e := by
  intro ty member
  rw [selected] at member
  cases member

theorem array_source_tracked (names arrays : List String) (types : String → Option Ty) (name : String)
    (e : Ir.Expr) (source : ArraySource names arrays types e) : name ∈ arrays → ArraySource names arrays types e := fun _ => source

theorem array_source_untracked (names arrays : List String) (types : String → Option Ty) (name : String)
    (e : Ir.Expr) (absent : name ∉ arrays) : name ∈ arrays → ArraySource names arrays types e := fun h => False.elim (absent h)

theorem assignment (doc : Doc) (original : Heap) (scope : Nat → Prop) (stored : ScopeStored original scope)
    (names arrays : List String) (types : String → Option Ty) (s after : St)
    (state : State doc original scope names arrays types s) (name : String) (e : Ir.Expr)
    (allowed : name ∈ names → ReadSource names arrays e)
    (readable : name ∈ arrays → ArraySource names arrays types e)
    (table : ∀ ty, types name = some ty → TableSource types ty e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : State doc original scope names arrays types (after.bind name v) := by
  obtain ⟨hl,_,extension,transport,_⟩ := evalAssign_selected doc s after scope names
    state.read.locals (state.read.stored stored) e v he
  have frame : HeapFrame s.heap after.heap scope := by
    intro n hn
    obtain ⟨obj,ho⟩ := state.read.stored stored n hn
    exact (extension n obj ho).trans ho.symm
  refine ⟨⟨heapFrame_trans original s.heap after.heap scope state.read.frame frame,?_,
    fun value hv => transport value (state.read.transport value hv),?_⟩,?_⟩
  · apply readLocals_setLocal after.heap scope names after.locals
      (hl ▸ fun key member value hv => transport value (state.read.locals key member value hv)) name v
    exact fun member => readSource_evalAssign doc s after scope names arrays state.read.locals state.read.arrays
      (state.read.stored stored) e (allowed member) v he
  · apply readArrays_setLocal after.heap scope arrays after.locals
      (hl ▸ fun key member value hv => (state.read.arrays key member value hv).transport frame transport) name v
    exact fun member => arraySource_evalAssign doc s after scope names arrays types state.read.locals state.read.arrays
      (state.read.stored stored) state.tables e (readable member) v he
  · apply TableLocals.setLocal doc after.heap types after.locals
      (hl ▸ state.tables.transport extension.domain) name v
    exact fun ty member => tableSource_evalAssign doc s after types state.tables ty e (table ty member) v he

theorem store (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (names arrays : List String) (types : String → Option Ty) (s after : St)
    (state : State doc original scope names arrays types s) (p : Place) (allowed : ReadPlace names p)
    (e : Ir.Expr) (source : ReadExpr names e) (v : Val)
    (he : evalE doc s e = some v) (hs : storePlace doc s p v = some after) :
    State doc original scope names arrays types after := by
  have hl := (storePlace_selected_effect doc s after scope names state.read.locals p allowed v hs).1
  exact ⟨read_store doc original scope names arrays s after state.read p allowed e source v he hs,
    hl ▸ state.tables.transport (storePlace_domain doc s after p v hs)⟩

theorem assign_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (types : String → Option Ty)
    (m : Method) (name : String) (e : Ir.Expr) (narrow : Bool)
    (hn : callNode (.assign name e narrow) = none)
    (allowed : name ∈ names m → ReadSource (names m) (arrays m) e)
    (readable : name ∈ arrays m → ArraySource (names m) (arrays m) types e)
    (table : ∀ ty, types name = some ty → TableSource types ty e) :
    InvariantStmt doc covered (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types)
      (ReadReturn (ReadScope entry) needed) m (.assign name e narrow) :=
  .assign name e narrow hn (fun s state after v he => assignment doc entry.heap (ReadScope entry)
    (fun _ scope => scope.1) (names m) (arrays m) types s after state name e allowed readable table v he)

theorem store_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (types : String → Option Ty)
    (m : Method) (p : Place) (e : Ir.Expr) (allowed : ReadPlace (names m) p) (source : ReadExpr (names m) e) :
    InvariantStmt doc covered (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types)
      (ReadReturn (ReadScope entry) needed) m (.store p e) :=
  .store p e (fun s state v after he hs => store doc entry.heap (ReadScope entry)
    (names m) (arrays m) types s after state p allowed e source v he hs)

theorem ret_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (types : String → Option Ty)
    (m : Method) (e : Option Ir.Expr)
    (allowed : needed m = true → ∀ expr, e = some expr → ReadExpr (names m) expr) :
    InvariantStmt doc covered (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types)
      (ReadReturn (ReadScope entry) needed) m (.ret e) := by
  apply InvariantStmt.ret
  intro s state value he demand v hv
  cases e with
  | none => cases he; cases hv
  | some e =>
    obtain ⟨out,ho,he⟩ := Option.map_eq_some_iff.mp he
    cases he
    cases hv
    exact readExpr_eval doc s (ReadScope entry) (names m) state.read.locals e (allowed demand e rfl) v ho

theorem initial_tables (doc : Doc) (h : Heap) (types : String → Option Ty) (params : List Param)
    (args : List Val) (locals : Locals)
    (check : params.all (fun p => (types p.name).isNone) = true)
    (bound : bindParams doc h false params args = some locals) : TableLocals doc h types locals := by
  intro name ty member raw looked
  have absent : ∀ p ∈ params, p.name ≠ name := by
    intro p hp same
    have none := List.all_eq_true.mp check p hp
    rw [same,member] at none
    cases none
  rw [bindParams_absent doc h params args locals name absent bound] at looked
  cases looked

theorem run_access (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (types : String → Option Ty)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types) (ReadReturn (ReadScope entry) needed) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (check : m.params.all (fun p => (types p.name).isNone) = true)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ReadScope entry) ∧
      (∀ v, Avoids entry.heap (ReadScope entry) v → Avoids heap (ReadScope entry) v) ∧
      ReadReturn (ReadScope entry) needed m heap statics value := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    have initial : State doc entry.heap (ReadScope entry) (names m) (arrays m) types ⟨locals,entry.heap,entry.statics⟩ := by
      have safe : ∀ name v, lookup locals name = some v → Avoids entry.heap (ReadScope entry) v := by
        intro name v hv
        exact bindParams_avoids doc entry.heap (ReadScope entry) false m.params entry.args locals
          (fun v member n reached scope => scope.2 v member reached) hb name v hv
      exact ⟨⟨heapFrame_refl _ _,fun name _ v hv => safe name v hv,fun _ hv => hv,
        fun name _ v hv => Or.inl (safe name v hv)⟩,initial_tables doc entry.heap types m.params entry.args locals check hb⟩
    obtain ⟨⟨_,state⟩,returned⟩ := executor_method_invariant doc covered
      (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types) (ReadReturn (ReadScope entry) needed)
      cert m ⟨locals,entry.heap,entry.statics⟩ hc initial heap statics value run
    exact ⟨state.read.frame,state.read.transport,returned⟩

theorem run_frame (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (types : String → Option Ty)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun m => State doc entry.heap (ReadScope entry) (names m) (arrays m) types) (ReadReturn (ReadScope entry) needed) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (check : m.params.all (fun p => (types p.name).isNone) = true)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ReadScope entry) :=
  (run_access doc id entry covered names arrays needed types cert m hm hc check heap statics value run).1
end Sem.Tv.NestedRead
