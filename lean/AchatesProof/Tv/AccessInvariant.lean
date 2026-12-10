import AchatesProof.Tv.AccessAllocation
import AchatesProof.Tv.ExecutorFrame
import AchatesProof.Tv.HeapOrigin

/-! A concrete protected-access invariant. The original scope is closed
backwards under original reach: an originally inaccessible object cannot be
made accessible by changing some other object. This lets the callee restore
the caller's saved locals, even when their mutable reachable heaps changed. -/
namespace Sem.Tv
open Ir

def ScopeClosed (h : Heap) (scope : Nat → Prop) : Prop :=
  ∀ a b, Reach h a b → scope b → scope a

theorem avoids_original (original current : Heap) (scope : Nat → Prop)
    (closed : ScopeClosed original scope) (v : Val) (safe : Avoids current scope v) :
    Avoids original scope v := by
  cases v with
  | ref r =>
    cases r with
    | none => intro n hn; cases hn
    | some root => exact fun n hn hs => safe.root (closed root n hn hs)
  | _ => intro n hn; cases hn

structure AccessState (original : Heap) (statics : Statics) (scope : Nat → Prop) (s : St) : Prop where
  frame : HeapFrame original s.heap scope
  statics : s.statics = statics
  locals : LocalsAvoid s.heap scope s.locals
  transport : ∀ v, Avoids original scope v → Avoids s.heap scope v
  origin : HeapOrigin original s.heap

def AccessReturn (scope : Nat → Prop) (_ : Method) (heap : Heap) (_ : Statics)
    (value : Option Val) : Prop := ∀ v, value = some v → Avoids heap scope v

theorem accessState_initial (s : St) (scope : Nat → Prop) (locals : LocalsAvoid s.heap scope s.locals) :
    AccessState s.heap s.statics scope s :=
  ⟨heapFrame_refl s.heap scope,rfl,locals,fun _ hv => hv,heapOrigin_refl s.heap⟩

theorem AccessState.stored {original : Heap} {statics : Statics} {scope : Nat → Prop} {s : St}
    (state : AccessState original statics scope s) (old : ScopeStored original scope) :
    ScopeStored s.heap scope := by
  intro n hn
  obtain ⟨obj,ho⟩ := old n hn
  exact ⟨obj,(state.frame n hn).trans ho⟩

theorem access_assignment (doc : Doc) (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (stored : ScopeStored original scope) (slots : List FieldKey)
    (safeSlots : ∀ key ∈ slots, ∀ v, lookup statics key = some v → Avoids original scope v)
    (e : Ir.Expr) (allowed : ∀ cls name ty, e = .load (.static cls name ty) → ⟨cls,name,ty⟩ ∈ slots)
    (s after : St) (state : AccessState original statics scope s) (name : String) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : AccessState original statics scope (after.bind name v) := by
  obtain ⟨hl,hst,ext,transport,safe⟩ := evalAssign_avoids doc s after scope state.locals
    (state.stored stored) e v (by
      intro cls field ty eq value hv
      rw [state.statics] at hv
      exact state.transport value (safeSlots _ (allowed cls field ty eq) value hv)) he
  refine ⟨heapFrame_trans original s.heap after.heap scope state.frame ?_,hst.trans state.statics,?_,
    fun value hv => transport value (state.transport value hv),
    state.origin.trans (evalAssign_origin doc s after e v he)⟩
  · intro n hn
    obtain ⟨obj,ho⟩ := state.stored stored n hn
    exact (ext n obj ho).trans ho.symm
  · apply localsAvoid_setLocal after.heap scope after.locals name v safe
    rw [hl]
    exact fun key value hv => transport value (state.locals key value hv)

theorem access_store (doc : Doc) (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (s after : St) (state : AccessState original statics scope s) (p : Place) (e : Ir.Expr) (v : Val)
    (he : evalE doc s e = some v) (hs : storePlace doc s p v = some after) :
    AccessState original statics scope after := by
  obtain ⟨hl,hst,frame,transport⟩ := storePlace_avoids doc s after scope state.locals p v
    (evalE_avoids doc s scope state.locals e v he) hs
  refine ⟨heapFrame_trans original s.heap after.heap scope state.frame frame,hst.trans state.statics,?_,
    fun value hv => transport value (state.transport value hv),
    state.origin.trans (storePlace_origin doc s after p v hs)⟩
  rw [hl]
  exact fun key value hv => transport value (state.locals key value hv)

theorem access_return (doc : Doc) (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (m : Method) (s : St) (state : AccessState original statics scope s) (e : Option Ir.Expr)
    (value : Option Val) (he : e.mapM (evalE doc s) = some value) :
    AccessReturn scope m s.heap s.statics value := by
  cases e with
  | none => cases he; intro v hv; cases hv
  | some e =>
    obtain ⟨v,hv,he⟩ := Option.map_eq_some_iff.mp he
    subst value
    intro out hout
    cases hout
    exact evalE_avoids doc s scope state.locals e v hv

theorem access_call_entry (doc : Doc) (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (s start : St) (state : AccessState original statics scope s) (callee : Method)
    (es : List Ir.Expr) (vs : List Val) (ha : evalArgs doc s es = some vs)
    (he : callEntry doc s callee vs = some start) : AccessState original statics scope start := by
  obtain ⟨hh,hst,hl⟩ := callEntry_avoids doc s start scope callee vs
    (evalArgs_avoids doc s scope state.locals es vs ha) he
  refine ⟨?_,hst.trans state.statics,hl,?_,?_⟩
  · rw [hh]; exact state.frame
  · rw [hh]; exact state.transport
  · rw [hh]; exact state.origin

theorem access_call_exit (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (closed : ScopeClosed original scope) (caller : St) (state : AccessState original statics scope caller)
    (callee : Method) (locals : Locals) (heap : Heap) (afterStatics : Statics) (value : Option Val)
    (after : AccessState original statics scope ⟨locals,heap,afterStatics⟩)
    (result : AccessReturn scope callee heap afterStatics value)
    (destination : Option String) (m : Method) :
    ExecInv (fun _ => AccessState original statics scope) (AccessReturn scope) m
      (.ok (finishCall caller {caller with heap,statics := afterStatics} destination value)) := by
  intro next completion h
  have hf : finishCall caller {caller with heap,statics := afterStatics} destination value =
      .fine (next,completion) := JResult.ok.inj h
  have hl : LocalsAvoid heap scope caller.locals := by
    intro name v hv
    exact after.transport v (avoids_original original caller.heap scope closed v (state.locals name v hv))
  obtain ⟨hh,hst,hc,hlocals⟩ := finishCall_avoids caller {caller with heap,statics := afterStatics}
    next scope destination value completion hl result hf
  subst completion
  refine ⟨⟨?_,hst.trans after.statics,hlocals,?_,?_⟩,True.intro⟩
  · rw [hh]; exact after.frame
  · rw [hh]; exact after.transport
  · rw [hh]; exact after.origin

/-- Stored old identities outside every argument and every declared read
slot. Unallocated numbers are deliberately excluded from the scope. -/
def ProtectedScope (doc : Doc) (id : String) (entry : Entry) (n : Nat) : Prop :=
  (∃ obj, entry.heap.get n = some obj) ∧ (∀ v ∈ entry.args, ¬ reach entry.heap v n) ∧
    ¬ slotReach doc id entry.heap entry.statics n

theorem reach_source_stored (h : Heap) (a b : Nat) (hr : Reach h a b) :
    (∃ obj, h.get b = some obj) → ∃ obj, h.get a = some obj := by
  induction hr with
  | refl => exact id
  | @step x y prior slot edge ih => exact fun _ => ih (edge_source_stored h x y slot edge)

theorem protectedScope_closed (doc : Doc) (id : String) (entry : Entry) :
    ScopeClosed entry.heap (ProtectedScope doc id entry) := by
  intro a b hr hb
  refine ⟨reach_source_stored entry.heap a b hr hb.1,?_,?_⟩
  · intro v hv ha
    exact hb.2.1 v hv (reach_step_trans v a b ha hr)
  · intro ⟨key,hkey,v,hv,ha⟩
    exact hb.2.2 ⟨key,hkey,v,hv,reach_step_trans v a b ha hr⟩
where
  reach_step_trans (v : Val) (a b : Nat) (ha : reach entry.heap v a) (hr : Reach entry.heap a b) :
      reach entry.heap v b := by
    cases v <;> try cases ha
    case ref r =>
      cases r with
      | none => cases ha
      | some root => exact reach_trans entry.heap root a b ha hr

theorem protectedScope_args (doc : Doc) (id : String) (entry : Entry) (v : Val) (hv : v ∈ entry.args) :
    Avoids entry.heap (ProtectedScope doc id entry) v := fun _n hn hs => hs.2.1 v hv hn

theorem protectedScope_slots (doc : Doc) (id : String) (entry : Entry) (key : FieldKey)
    (hk : key ∈ reads doc id) (v : Val) (hv : lookup entry.statics key = some v) :
    Avoids entry.heap (ProtectedScope doc id entry) v :=
  fun _n hn hs => hs.2.2 ⟨key,hk,v,hv,hn⟩

/-- Extract the concrete outside-arguments/read-slots frame and unchanged
statics from one closed finite certificate. Its per-node obligations above
make no assumption about the remainder of a method or a callee's execution. -/
theorem access_method_frame (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m)
    (m : Method) (s : St) (hc : covered m)
    (initial : AccessState entry.heap entry.statics (ProtectedScope doc id entry) s)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : runMethod doc s m = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ProtectedScope doc id entry) ∧ statics = entry.statics ∧ HeapOrigin entry.heap heap ∧
      AccessReturn (ProtectedScope doc id entry) m heap statics value := by
  obtain ⟨⟨locals,state⟩,result⟩ := executor_method_invariant doc covered
    (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
    (AccessReturn (ProtectedScope doc id entry)) cert m s hc initial heap statics value run
  exact ⟨state.frame,state.statics,state.origin,result⟩

/-- The actual public `run` boundary binds ordinary entry arguments. Its
local provenance follows from those arguments, without an invariant premise
on an arbitrary start state and without any additional manifest assumption. -/
theorem access_run_frame (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ProtectedScope doc id entry) ∧ statics = entry.statics ∧
      HeapOrigin entry.heap heap ∧ AccessReturn (ProtectedScope doc id entry) m heap statics value := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    have safe := bindParams_avoids doc entry.heap (ProtectedScope doc id entry) false m.params entry.args locals
      (protectedScope_args doc id entry) hb
    exact access_method_frame doc id entry covered cert m ⟨locals,entry.heap,entry.statics⟩ hc
      (accessState_initial ⟨locals,entry.heap,entry.statics⟩ _ safe) heap statics value run

/-- Keep the executor's access transport beside its ordinary frame facts.
The post-call argument roots may have changed descendants, so their old
separation alone cannot establish their new separation from a retained root. -/
theorem access_run_transport (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    (HeapFrame entry.heap heap (ProtectedScope doc id entry) ∧ statics = entry.statics ∧
      HeapOrigin entry.heap heap ∧ AccessReturn (ProtectedScope doc id entry) m heap statics value) ∧
    (∀ v, Avoids entry.heap (ProtectedScope doc id entry) v →
      Avoids heap (ProtectedScope doc id entry) v) := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    have safe := bindParams_avoids doc entry.heap (ProtectedScope doc id entry) false m.params entry.args locals
      (protectedScope_args doc id entry) hb
    obtain ⟨⟨after,state⟩,result⟩ := executor_method_invariant doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) cert m ⟨locals,entry.heap,entry.statics⟩ hc
      (accessState_initial ⟨locals,entry.heap,entry.statics⟩ _ safe) heap statics value run
    exact ⟨⟨state.frame,state.statics,state.origin,result⟩,state.transport⟩

theorem access_assign_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (name : String) (e : Ir.Expr) (narrow : Bool)
    (hn : callNode (.assign name e narrow) = none)
    (allowed : ∀ cls name ty, e = .load (.static cls name ty) → ⟨cls,name,ty⟩ ∈ reads doc id) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m (.assign name e narrow) :=
  .assign name e narrow hn (fun s state after v he =>
    access_assignment doc entry.heap entry.statics (ProtectedScope doc id entry) (fun _ hn => hn.1)
      (reads doc id) (protectedScope_slots doc id entry) e allowed s after state name v he)

theorem access_store_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (p : Place) (e : Ir.Expr) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m (.store p e) :=
  .store p e (fun s state v after he hs =>
    access_store doc entry.heap entry.statics (ProtectedScope doc id entry) s after state p e v he hs)

theorem access_ret_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (e : Option Ir.Expr) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m (.ret e) :=
  .ret e (fun s state v he =>
    access_return doc entry.heap entry.statics (ProtectedScope doc id entry) m s state e v he)

theorem access_call_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (callee : Method) (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start ha he => access_call_entry doc entry.heap entry.statics
      (ProtectedScope doc id entry) s start state callee args vs ha he)
    (fun s state locals heap statics value after result => access_call_exit entry.heap entry.statics
      (ProtectedScope doc id entry) (protectedScope_closed doc id entry) s state callee
        locals heap statics value after result destination m)

theorem access_method (doc : Doc) (covered : Method → Prop) (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method)
    (body : InvariantStmts doc covered inv returned m m.body)
    (outlines : ∀ o ∈ m.outlines, InvariantStmts doc covered inv returned m o.body) :
    InvariantMethod doc covered inv returned m := ⟨body,outlines⟩

theorem invariant_cases_nil (doc : Doc) (covered : Method → Prop) (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) :
    ∀ keys body, (keys,body) ∈ ([] : List (List String × List Stmt)) →
      InvariantStmts doc covered inv returned m body := by
  intro keys body h; cases h

theorem invariant_cases_cons (doc : Doc) (covered : Method → Prop) (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method)
    (keys : List String) (body : List Stmt) (rest : List (List String × List Stmt))
    (head : InvariantStmts doc covered inv returned m body)
    (tail : ∀ keys body, (keys,body) ∈ rest → InvariantStmts doc covered inv returned m body) :
    ∀ ks bs, (ks,bs) ∈ (keys,body)::rest → InvariantStmts doc covered inv returned m bs := by
  intro ks bs h
  rcases List.mem_cons.mp h with eq | mem
  · cases eq; exact head
  · exact tail ks bs mem

/-- The generic certificate never assumes that a static load is in the
read set: the concrete document must provide this finite membership proof. -/
theorem access_static_load (doc : Doc) (id : String) (cls name : String) (ty : Ty)
    (member : FieldKey.mk cls name ty ∈ reads doc id) :
    ∀ c n t, Ir.Expr.load (.static cls name ty) = .load (.static c n t) →
      FieldKey.mk c n t ∈ reads doc id := by
  intro c n t eq
  cases eq
  exact member

theorem access_other_expr (doc : Doc) (id : String) (e : Ir.Expr)
    (notStatic : match e with | .load (.static _ _ _) => False | _ => True) :
    ∀ cls name ty, e = .load (.static cls name ty) → ⟨cls,name,ty⟩ ∈ reads doc id := by
  intro cls name ty eq
  subst e
  exact False.elim notStatic

end Sem.Tv
