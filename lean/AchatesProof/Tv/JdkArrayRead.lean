import AchatesProof.Tv.JdkArrayRows

/-! A node-local external-call certificate for independent read preservation.
Only the row's write positions demand strict provenance. -/
namespace Sem.Tv
open Ir

def ReadJdkWrites (names : List String) (positions : List Nat) (args : List Ir.Expr) : Prop :=
  ∀ i, i ∈ positions → ∀ e, args[i]? = some e → ReadExpr names e

theorem readJdkWrites_nil (names : List String) (args : List Ir.Expr) :
    ReadJdkWrites names [] args := by
  intro i member
  cases member

theorem readJdkWrites_cons (names : List String) (args : List Ir.Expr) (i : Nat)
    (rest : List Nat) (e : Ir.Expr) (selected : args[i]? = some e)
    (allowed : ReadExpr names e) (tail : ReadJdkWrites names rest args) :
    ReadJdkWrites names (i::rest) args := by
  intro j member out found
  rcases List.mem_cons.mp member with eq | member
  · subst j
    cases Option.some.inj (selected.symm.trans found)
    exact allowed
  · exact tail j member out found

theorem evalArgs_at (doc : Doc) (s : St) (args : List Ir.Expr) (values : List Val)
    (evaluated : evalArgs doc s args = some values) (i : Nat) (v : Val)
    (selected : values[i]? = some v) :
    ∃ e, args[i]? = some e ∧ evalE doc s e = some v := by
  induction args generalizing values i with
  | nil => cases evaluated; cases selected
  | cons e es ih =>
    obtain ⟨head,he,evaluated⟩ := Option.bind_eq_some_iff.mp evaluated
    obtain ⟨tail,ht,evaluated⟩ := Option.bind_eq_some_iff.mp evaluated
    cases evaluated
    cases i with
    | zero => cases selected; exact ⟨e,rfl,he⟩
    | succ i =>
      obtain ⟨out,source,hv⟩ := ih tail ht i selected
      exact ⟨out,source,hv⟩

theorem ReadJdkWrites.eval (doc : Doc) (s : St) (scope : Nat → Prop)
    (names : List String) (positions : List Nat) (args : List Ir.Expr)
    (locals : ReadLocals s.heap scope names s.locals) (policy : ReadJdkWrites names positions args)
    (values : List Val) (evaluated : evalArgs doc s args = some values) :
    ∀ v ∈ jdkWriteValues positions values, Avoids s.heap scope v := by
  intro v member
  obtain ⟨i,inside,selected⟩ := List.mem_filterMap.mp member
  obtain ⟨e,source,value⟩ := evalArgs_at doc s args values evaluated i v selected
  exact readExpr_eval doc s scope names locals e (policy i inside e source) v value

theorem read_jdk_array_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (positions : List Nat) (hn : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkArrayRow target positions)
    (policy : ReadJdkWrites (names m) positions args) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m stmt := by
  apply InvariantStmt.external stmt destination target args hn absent
  intro s state values post value evaluated run
  have stored : ScopeStored entry.heap (ReadScope entry) := fun _ hn => hn.1
  obtain ⟨after,safe⟩ := (row s values post value run).read entry.heap (ReadScope entry)
    (names m) (arrays m) s post _ value state stored
      (policy.eval doc s (ReadScope entry) (names m) positions args state.locals values evaluated)
  exact read_call_exit entry.heap (ReadScope entry) (readScope_closed entry)
    (names m) (arrays m) (names m) (arrays m) s state post.locals post.heap post.statics after
    destination value (fun _ _ _ => safe) m (ReadReturn (ReadScope entry) needed)

/-- A bulk primitive write cannot replace a protected value-class object:
its actual input is an array, and the existing frame keeps that object. -/
theorem JdkArrayEffect.values (doc : Doc) (id : String) (entry : Entry)
    (names : List String) (s post : St) (writes : List Val) (value : Option Val)
    (state : ValueState entry.heap (ValueScope doc id entry) names s)
    (effect : JdkArrayEffect s writes post value) :
    ValueState entry.heap (ValueScope doc id entry) names post ∧
      ∀ v, value = some v → RootSafe (ValueScope doc id entry) v := by
  cases effect with
  | write n obj _ prior _ =>
    have outside : ¬ ValueScope doc id entry n := by
      intro inside
      have current := state.frame n inside
      obtain ⟨cls,fs,stored,_,_⟩ := inside
      obtain ⟨elem,a,array⟩ := prior
      have same := array.symm.trans (current.trans stored)
      cases same
    exact ⟨⟨heapFrame_trans _ _ _ _ state.frame
      (heap_set_frame s.heap n obj _ (by intro x hx eq; subst x; exact outside hx)),state.locals⟩,
      by intro v eq; cases eq⟩
  | alloc h n obj leaf allocated =>
    obtain ⟨frame,_,safe⟩ := heap_alloc_leaf_avoids s.heap h (ValueScope doc id entry) obj n
      (valueState_stored doc id entry names s state) allocated leaf
    refine ⟨⟨heapFrame_trans _ _ _ _ state.frame frame,state.locals⟩,?_⟩
    intro v eq x ref
    cases eq
    cases ref
    exact safe.root

theorem value_jdk_array_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (positions : List Nat) (hn : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkArrayRow target positions) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m stmt := by
  apply InvariantStmt.external stmt destination target args hn absent
  intro s state values post value _ run next completion result
  obtain ⟨after,safe⟩ := (row s values post value run).values doc id entry (names m) s post _ value state
  cases destination with
  | none => cases result; exact ⟨⟨after.frame,state.locals⟩,True.intro⟩
  | some name =>
    cases value with
    | none => cases result
    | some v =>
      cases result
      exact ⟨⟨after.frame,writableLocals_setLocal _ (names m) s.locals state.locals name (widen v)
        (fun _ => (safe v rfl).widen)⟩,True.intro⟩

end Sem.Tv
