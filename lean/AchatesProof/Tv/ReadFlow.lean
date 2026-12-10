import AchatesProof.Tv.ReadFrame
import Lean

/-! Flow-sensitive read-slot certificates for finite statement sequences.
The original interpreter is the subject of every lemma. Local safety may be
forgotten at an assignment and re-established by a later allocation. -/
namespace Sem.Tv.ReadFlow
open Ir

structure State (entry : Entry) (names nulls : List String) (s : St) : Prop where
  read : ReadState entry.heap (ReadScope entry) names [] s
  nulls : ∀ name ∈ nulls, lookup s.locals name = some (.ref none)

def Post (entry : Entry) (names nulls : List String) (s : St) (c : Compl) : Prop :=
  HeapFrame entry.heap s.heap (ReadScope entry) ∧ (c = .normal → State entry names nulls s)

def Body (doc : Doc) (m : Method) (entry : Entry)
    (before bn after an : List String) (body : List Stmt) : Prop :=
  ∀ s, State entry before bn s → ∀ t c,
    runStmts doc m s body = .ok (.fine (t,c)) → Post entry after an t c

def Step (doc : Doc) (m : Method) (entry : Entry)
    (before bn after an : List String) (stmt : Stmt) : Prop :=
  ∀ s, State entry before bn s → ∀ t c,
    runStmt doc m s stmt = .ok (.fine (t,c)) → Post entry after an t c

theorem State.weaken (entry : Entry) (before bn after an : List String) (s : St)
    (names : ∀ n ∈ after, n ∈ before) (nulls : ∀ n ∈ an, n ∈ bn)
    (state : State entry before bn s) : State entry after an s :=
  ⟨⟨state.read.frame, fun n member => state.read.locals n (names n member),
      state.read.transport, by intro n member; cases member⟩,
    fun n member => state.nulls n (nulls n member)⟩

theorem body_nil (doc : Doc) (m : Method) (entry : Entry) (names nulls : List String) :
    Body doc m entry names nulls names nulls [] := by
  intro s state t c run
  rw [runStmts.eq_1] at run
  cases run
  exact ⟨state.read.frame, fun _ => state⟩

theorem body_cons (doc : Doc) (m : Method) (entry : Entry)
    (before bn middle mn after an : List String) (stmt : Stmt) (rest : List Stmt)
    (step : Step doc m entry before bn middle mn stmt)
    (tail : Body doc m entry middle mn after an rest) :
    Body doc m entry before bn after an (stmt :: rest) := by
  intro s state t c run
  rw [runStmts.eq_2] at run
  obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
  cases out with
  | stuck => cases hc
  | fine pair =>
    obtain ⟨next,completion⟩ := pair
    have result := step s state next completion ho
    cases completion with
    | normal => exact tail next (result.2 rfl) t c hc
    | brk target => cases hc; exact ⟨result.1, by intro h; cases h⟩
    | cont target => cases hc; exact ⟨result.1, by intro h; cases h⟩
    | ret value => cases hc; exact ⟨result.1, by intro h; cases h⟩

def NullSource (doc : Doc) (nulls : List String) (e : Ir.Expr) : Prop :=
  ∀ s, (∀ n ∈ nulls, lookup s.locals n = some (.ref none)) →
    ∀ after v, evalAssign doc s e = some (after,v) → v = .ref none

theorem null_const (doc : Doc) (nulls : List String) (ty : Ty) (text : String)
    (checked : ∀ s, evalAssign doc s (.const ty text) = some (s,.ref none)) :
    NullSource doc nulls (.const ty text) := by
  intro s _ after v run
  rw [checked s] at run
  cases run
  rfl

theorem null_copy (doc : Doc) (nulls : List String) (name : String) (member : name ∈ nulls) :
    NullSource doc nulls (.load (.local name)) := by
  intro s known after v run
  simp only [evalAssign,readPlace,known name member] at run
  cases run
  rfl

theorem assignment (doc : Doc) (m : Method) (entry : Entry)
    (before bn after an : List String) (name : String) (e : Ir.Expr) (narrow : Bool)
    (noCall : callNode (.assign name e narrow) = none)
    (keep : ∀ n ∈ after, n ≠ name → n ∈ before)
    (keepNull : ∀ n ∈ an, n ≠ name → n ∈ bn)
    (allowed : name ∈ after → ReadSource before [] e)
    (newNull : name ∈ an → NullSource doc bn e) :
    Step doc m entry before bn after an (.assign name e narrow) := by
  intro s state t c run
  rw [runStmt.eq_def] at run
  simp only [noCall] at run
  cases he : evalAssign doc s e with
  | none => simp only [he] at run; cases run
  | some pair =>
    obtain ⟨next,v⟩ := pair
    simp only [he] at run
    cases run
    obtain ⟨hl,_,extension,transport,_⟩ := evalAssign_selected doc s next (ReadScope entry) before
      state.read.locals (state.read.stored (fun _ scope => scope.1)) e v he
    have frame : HeapFrame s.heap next.heap (ReadScope entry) := by
      intro n hn
      obtain ⟨obj,ho⟩ := state.read.stored (fun _ scope => scope.1) n hn
      exact (extension n obj ho).trans ho.symm
    have total := heapFrame_trans entry.heap s.heap next.heap (ReadScope entry) state.read.frame frame
    refine ⟨total, fun _ => ⟨⟨total,?_,fun value hv => transport value (state.read.transport value hv),?_⟩,?_⟩⟩
    · intro key member out value
      by_cases eq : name = key
      · rw [lookup_bind,lookup_cons_eq name key v next.locals eq] at value
        cases value
        exact readSource_evalAssign doc s next (ReadScope entry) before [] state.read.locals state.read.arrays
          (state.read.stored (fun _ scope => scope.1)) e (allowed (eq.symm ▸ member)) v he
      · rw [lookup_bind,lookup_cons_ne name key v next.locals eq,hl] at value
        exact transport out (state.read.locals key (keep key member (Ne.symm eq)) out value)
    · intro key member; cases member
    · intro key member
      by_cases eq : name = key
      · rw [lookup_bind,lookup_cons_eq name key v next.locals eq]
        exact congrArg some (newNull (eq.symm ▸ member) s state.nulls next v he)
      · rw [lookup_bind,lookup_cons_ne name key v next.locals eq,hl]
        exact state.nulls key (keepNull key member (Ne.symm eq))

theorem store (doc : Doc) (m : Method) (entry : Entry) (names nulls : List String)
    (p : Place) (e : Ir.Expr) (allowed : ReadPlace names p) (source : ReadExpr names e) :
    Step doc m entry names nulls names nulls (.store p e) := by
  intro s state t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases he : evalE doc s e >>= storePlace doc s p with
  | none => simp only [he] at run; cases run
  | some next =>
    simp only [he] at run
    cases run
    obtain ⟨v,hv,hs⟩ := Option.bind_eq_some_iff.mp he
    have kept := read_store doc entry.heap (ReadScope entry) names [] s t state.read p allowed e source v hv hs
    have hl := (storePlace_selected_effect doc s t (ReadScope entry) names state.read.locals p allowed v hs).1
    exact ⟨kept.frame,fun _ => ⟨kept,fun key member => hl ▸ state.nulls key member⟩⟩

theorem step_weaken (doc : Doc) (m : Method) (entry : Entry)
    (before bn mid mn after an : List String) (stmt : Stmt)
    (names : ∀ n ∈ after, n ∈ mid) (nulls : ∀ n ∈ an, n ∈ mn)
    (proof : Step doc m entry before bn mid mn stmt) :
    Step doc m entry before bn after an stmt := by
  intro s state t c run
  have p := proof s state t c run
  exact ⟨p.1, fun h => State.weaken entry mid mn after an t names nulls (p.2 h)⟩

theorem body_weaken (doc : Doc) (m : Method) (entry : Entry)
    (before bn mid mn after an : List String) (body : List Stmt)
    (names : ∀ n ∈ after, n ∈ mid) (nulls : ∀ n ∈ an, n ∈ mn)
    (proof : Body doc m entry before bn mid mn body) :
    Body doc m entry before bn after an body := by
  intro s state t c run
  have p := proof s state t c run
  exact ⟨p.1, fun h => State.weaken entry mid mn after an t names nulls (p.2 h)⟩

theorem branch (doc : Doc) (m : Method) (entry : Entry)
    (before bn after an : List String) (cond : Cond) (yes no : List Stmt)
    (hy : Body doc m entry before bn after an yes) (hn : Body doc m entry before bn after an no) :
    Step doc m entry before bn after an (.ite cond yes no) := by
  intro s state t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases h : evalC doc s cond with
  | none => simp only [h] at run; cases run
  | some b => cases b <;> simp only [h] at run
              exact hn s state t c run
              exact hy s state t c run

theorem branch_known (doc : Doc) (m : Method) (entry : Entry)
    (before bn after an : List String) (cond : Cond) (yes no : List Stmt) (b : Bool)
    (known : ∀ s, State entry before bn s → evalC doc s cond = some b)
    (selected : Body doc m entry before bn after an (if b then yes else no)) :
    Step doc m entry before bn after an (.ite cond yes no) := by
  intro s state t c run
  rw [runStmt.eq_def] at run
  simp only [callNode,known s state] at run
  exact selected s state t c run

theorem stationary (doc : Doc) (m : Method) (entry : Entry) (names nulls : List String) (stmt : Stmt)
    (same : ∀ s t c, runStmt doc m s stmt = .ok (.fine (t,c)) → t = s) :
    Step doc m entry names nulls names nulls stmt := by
  intro s state t c run
  cases same s t c run
  exact ⟨state.read.frame,fun _ => state⟩

theorem nonnull_same (doc : Doc) (m : Method) (name : String) :
    ∀ s t c, runStmt doc m s (.checkNonnull (.local name)) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases h : lookup s.locals name with
  | none => simp only [h] at run; cases run
  | some v =>
    cases v <;> simp only [h] at run
    all_goals try cases run
    obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases hu
    rfl

theorem index_same (doc : Doc) (m : Method) (p : Place) (e : Ir.Expr) :
    ∀ s t c, runStmt doc m s (.checkIndex p e) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases ha : arrayAt s p with
  | none => simp only [ha] at run; cases run
  | some triple =>
    obtain ⟨id,ty,a⟩ := triple
    cases he : evalE doc s e with
    | none => simp only [ha,he] at run; cases run
    | some v =>
      cases v <;> simp only [ha,he] at run
      all_goals try cases run
      obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
      cases hu
      rfl

theorem newsize_same (doc : Doc) (m : Method) (e : Ir.Expr) :
    ∀ s t c, runStmt doc m s (.checkNewsize e) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases he : evalE doc s e with
  | none => simp only [he] at run; cases run
  | some v =>
    cases v <;> simp only [he] at run
    all_goals try cases run
    obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases hu
    rfl

theorem divisor_same (doc : Doc) (m : Method) (e : Ir.Expr) :
    ∀ s t c, runStmt doc m s (.checkDivisor e) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases he : evalE doc s e with
  | none => simp only [he] at run; cases run
  | some v =>
    cases v <;> simp only [he] at run
    all_goals try cases run
    all_goals
      obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
      cases hu
      rfl

theorem ret_same (doc : Doc) (m : Method) (e : Option Ir.Expr) :
    ∀ s t c, runStmt doc m s (.ret e) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases e with
  | none => cases run; rfl
  | some e =>
    cases he : evalE doc s e <;> simp only [he] at run <;> cases run
    rfl

theorem throw_same (doc : Doc) (m : Method) (cls : String) :
    ∀ s t c, runStmt doc m s (.throw cls) = .ok (.fine (t,c)) → t = s := by
  intro s t c run
  rw [runStmt.eq_def] at run
  simp only [callNode] at run
  cases he : exnOf doc cls <;> simp only [he] at run <;> cases run

theorem condition_null (doc : Doc) (entry : Entry) (names nulls : List String)
    (name op : String) (b : Bool) (member : name ∈ nulls)
    (checked : (if op == "isnull" then some true else if op == "notnull" then some false else none) = some b) :
    ∀ s, State entry names nulls s → evalC doc s (.nullcmp op (.load (.local name))) = some b := by
  intro s state
  simp only [evalC,evalE,state.nulls name member]
  split <;> simp_all [Java.isnull_def,Java.notnull_def]

theorem nonnull_abort (doc : Doc) (m : Method) (entry : Entry) (names nulls : List String)
    (name : String) (rest : List Stmt) (member : name ∈ nulls) :
    Body doc m entry names nulls names nulls (.checkNonnull (.local name) :: rest) := by
  intro s state t c run
  rw [runStmts.eq_2,runStmt.eq_def] at run
  simp only [callNode,state.nulls name member,Java.checkNonnull_def] at run
  cases run

theorem initial (doc : Doc) (entry : Entry) (m : Method) (names : List String) (locals : Locals)
    (bound : bindParams doc entry.heap false m.params entry.args = some locals) :
    State entry names [] ⟨locals,entry.heap,entry.statics⟩ := by
  have safe : ∀ name v, lookup locals name = some v → Avoids entry.heap (ReadScope entry) v := by
    intro name v hv
    exact bindParams_avoids doc entry.heap (ReadScope entry) false m.params entry.args locals
      (fun v member n reached scope => scope.2 v member reached) bound name v hv
  exact ⟨⟨heapFrame_refl _ _,fun name _ v hv => safe name v hv,fun _ hv => hv,
    by intro name member; cases member⟩,by intro name member; cases member⟩

theorem run_frame (doc : Doc) (entry : Entry) (id : String) (m : Method)
    (before after an : List String) (found : findMethod doc id = some (.lifted m))
    (proof : Body doc m entry before [] after an m.body) :
    ∀ heap statics value, Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value)) →
      HeapFrame entry.heap heap (ReadScope entry) := by
  intro heap statics value run
  simp only [Sem.run,found] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    rw [runMethod.eq_def] at run
    obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases out with
    | stuck => cases hc
    | fine pair =>
      obtain ⟨last,completion⟩ := pair
      have framed := (proof _ (initial doc entry m before locals hb) last completion ho).1
      cases completion <;> simp only at hc
      all_goals try cases hc
      split at hc
      · cases hc; exact framed
      · cases hc

theorem member_yes (p : Prop) (name : String) (names : List String) (proof : p) : name ∈ names → p :=
  fun _ => proof

theorem member_no (p : Prop) (name : String) (names : List String) (absent : name ∉ names) : name ∈ names → p :=
  fun present => False.elim (absent present)

end Sem.Tv.ReadFlow

namespace AchatesProof.Tv.ReadFlow
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def literal (e : Expr) : MetaM String := do
  let .lit (.strVal s) ← reduce e | throwError "nonliteral flow name"
  return s

private def names (xs : Array String) : MetaM Expr := mkListLit (mkConst ``String) (xs.toList.map mkStrLit)

private def checked (p : Expr) : MetaM Expr := do
  unless (← reduce (← mkDecide p)).isConstOf ``Bool.true do throwError "read-flow side condition does not hold"
  return mkExpectedPropHint (← mkDecideProof p) p

private structure Policy where
  safe : Array String := #[]
  nulls : Array String := #[]

private def place? (before : Expr) (p : Expr) : MetaM (Option Expr) := do
  let p ← reduce p
  let base ← if p.isAppOf ``Sem.Ir.Place.elem || p.isAppOf ``Sem.Ir.Place.field then
      reduce p.getAppArgs[0]!
    else pure p
  if base.isAppOf ``Sem.Ir.Place.local then
    let member ← mkAppM ``Membership.mem #[before,base.appArg!]
    unless (← reduce (← mkDecide member)).isConstOf ``Bool.true do return none
    return some (← checked member)
  let predicate ← reduce (← mkAppM ``Sem.Tv.ReadPlace #[before,p])
  if predicate.isConstOf ``True then return some (mkConst ``True.intro)
  return none

private def source? (before : Expr) (e : Expr) : MetaM (Option Expr) := do
  let e ← reduce e
  if e.isAppOf ``Sem.Ir.Expr.load then
    let some proof ← place? before e.appArg! | return none
    return some (mkAppN (mkConst ``Sem.Tv.ReadSource.safe) #[before,← names #[],e,proof])
  let test ← mkAppM ``Sem.Tv.readPure #[e]
  unless (← reduce test).isConstOf ``Bool.true do return none
  let proof ← mkAppM ``Sem.Tv.readExpr_other #[before,e,← mkEqRefl test]
  return some (mkAppN (mkConst ``Sem.Tv.ReadSource.safe) #[before,← names #[],e,proof])

private def nullSource? (doc bn : Expr) (policy : Policy) (e : Expr) : MetaM (Option Expr) := do
  let e ← reduce e
  if e.isAppOfArity ``Sem.Ir.Expr.const 2 then
    let a := e.getAppArgs
    unless (← literal a[1]!) == "null" do return none
    let cert ← withLocalDeclD `s (mkConst ``Sem.St) fun s => do
      let result ← mkAppM ``Option.some #[← mkAppM ``Prod.mk #[s,← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[some (mkConst ``Nat)]]]]
      let query ← mkAppM ``Sem.evalAssign #[doc,s,e]
      unless ← isDefEq query result do throwError "read-flow null constant does not evaluate to null"
      mkLambdaFVars #[s] (mkExpectedPropHint (← mkEqRefl result) (← mkEq query result))
    return some (← mkAppM ``Sem.Tv.ReadFlow.null_const #[doc,bn,a[0]!,a[1]!,cert])
  if e.isAppOf ``Sem.Ir.Expr.load then
    let p ← reduce e.appArg!
    if p.isAppOf ``Sem.Ir.Place.local then
      let name ← literal p.appArg!
      if policy.nulls.contains name then
        return some (← mkAppM ``Sem.Tv.ReadFlow.null_copy #[doc,bn,p.appArg!,← checked (← mkAppM ``Membership.mem #[bn,p.appArg!])])
  return none

private def obligation (before after : Expr) (target : Option Expr := none) : MetaM Expr :=
  withLocalDeclD `name (mkConst ``String) fun name => do
    let member ← mkAppM ``Membership.mem #[after,name]
    let conclusion ← mkAppM ``Membership.mem #[before,name]
    let conclusion ← match target with
      | none => pure conclusion
      | some target => mkArrow (← mkAppM ``Ne #[name,target]) conclusion
    mkForallFVars #[name] (← mkArrow member conclusion)

private def conditional (p name list : Expr) (proof : Option Expr) : MetaM Expr := do
  match proof with
  | some proof => mkAppM ``Sem.Tv.ReadFlow.member_yes #[p,name,list,proof]
  | none => mkAppM ``Sem.Tv.ReadFlow.member_no #[p,name,list,← checked (← mkAppM ``Not #[← mkAppM ``Membership.mem #[list,name]])]


mutual
  private partial def body (doc m entry : Expr) (policy : Policy) (stmts : Expr) : MetaM (Policy × Expr) := do
    let before ← names policy.safe
    let bn ← names policy.nulls
    let list ← reduce stmts
    if list.isAppOf ``List.nil then
      return (policy,← mkAppM ``Sem.Tv.ReadFlow.body_nil #[doc,m,entry,before,bn])
    unless list.isAppOfArity ``List.cons 3 do throwError "invalid read-flow statement list"
    let stmt ← reduce list.getAppArgs[1]!
    let rest := list.getAppArgs[2]!
    if stmt.isAppOf ``Sem.Ir.Stmt.checkNonnull then
      let p ← reduce stmt.appArg!
      if p.isAppOf ``Sem.Ir.Place.local then
        let name ← literal p.appArg!
        if policy.nulls.contains name then
          return (policy,← mkAppM ``Sem.Tv.ReadFlow.nonnull_abort
            #[doc,m,entry,before,bn,p.appArg!,rest,← checked (← mkAppM ``Membership.mem #[bn,p.appArg!])])
    let (middle,head) ← step doc m entry policy stmt
    let (after,tail) ← body doc m entry middle rest
    return (after,← mkAppM ``Sem.Tv.ReadFlow.body_cons
      #[doc,m,entry,before,bn,← names middle.safe,← names middle.nulls,← names after.safe,← names after.nulls,stmt,rest,head,tail])

  private partial def step (doc m entry : Expr) (policy : Policy) (stmt : Expr) : MetaM (Policy × Expr) := do
    let before ← names policy.safe
    let bn ← names policy.nulls
    let a := stmt.getAppArgs
    let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
    unless call.isAppOf ``Option.none do throwError "read-flow fallback needs a call-free sequence"
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let name ← literal a[0]!
      let source ← source? before a[1]!
      let null ← nullSource? doc bn policy a[1]!
      let next : Policy := {
        safe := (policy.safe.filter (· != name)) ++ (if source.isSome then #[name] else #[])
        nulls := (policy.nulls.filter (· != name)) ++ (if null.isSome then #[name] else #[])}
      let after ← names next.safe
      let an ← names next.nulls
      let allowed ← conditional (← mkAppM ``Sem.Tv.ReadSource #[before,← names #[],a[1]!]) a[0]! after source
      let known ← conditional (← mkAppM ``Sem.Tv.ReadFlow.NullSource #[doc,bn,a[1]!]) a[0]! an null
      let proof ← mkAppM ``Sem.Tv.ReadFlow.assignment
        #[doc,m,entry,before,bn,after,an,a[0]!,a[1]!,a[2]!,← mkEqRefl call,
          ← checked (← obligation before after (some a[0]!)),← checked (← obligation bn an (some a[0]!)),allowed,known]
      return (next,proof)
    | ``Sem.Ir.Stmt.store =>
      let some place ← place? before a[0]! | throwError "read-flow write target is not safe"
      let e ← reduce a[1]!
      let expression ← if e.isAppOf ``Sem.Ir.Expr.load then
          let p ← reduce e.appArg!
          unless p.isAppOf ``Sem.Ir.Place.local do throwError "read-flow store source needs a local or pure scalar"
          let member ← checked (← mkAppM ``Membership.mem #[before,p.appArg!])
          let rhs ← mkAppM ``Sem.Tv.writableRhs_copy #[before,p.appArg!,member]
          mkAppM ``Sem.Tv.readExpr_of_writable #[before,e,rhs]
        else do
          let test ← mkAppM ``Sem.Tv.readPure #[e]
          unless (← reduce test).isConstOf ``Bool.true do throwError "read-flow store source is not pure"
          mkAppM ``Sem.Tv.readExpr_other #[before,e,← mkEqRefl test]
      return (policy,← mkAppM ``Sem.Tv.ReadFlow.store #[doc,m,entry,before,bn,a[0]!,a[1]!,place,expression])
    | ``Sem.Ir.Stmt.ite =>
      let cond ← reduce a[0]!
      if cond.isAppOfArity ``Sem.Ir.Cond.nullcmp 2 then
        let ca := cond.getAppArgs
        let value ← reduce ca[1]!
        if value.isAppOf ``Sem.Ir.Expr.load then
          let p ← reduce value.appArg!
          if p.isAppOf ``Sem.Ir.Place.local then
            let name ← literal p.appArg!
            let op ← literal ca[0]!
            if policy.nulls.contains name && (op == "isnull" || op == "notnull") then
              let b := mkConst (if op == "isnull" then ``Bool.true else ``Bool.false)
              let member ← checked (← mkAppM ``Membership.mem #[bn,p.appArg!])
              -- The row's operator and Boolean are closed data; ordinary
              -- decidable equality checks this exact selection.
              let expected ← mkAppM ``Option.some #[b]
              let check ← checked (← mkEq expected expected)
              let known ← mkAppM ``Sem.Tv.ReadFlow.condition_null #[doc,entry,before,bn,p.appArg!,ca[0]!,b,member,check]
              let (next,selected) ← body doc m entry policy (if op == "isnull" then a[1]! else a[2]!)
              return (next,← mkAppM ``Sem.Tv.ReadFlow.branch_known
                #[doc,m,entry,before,bn,← names next.safe,← names next.nulls,cond,a[1]!,a[2]!,b,known,selected])
      let (yes,hy) ← body doc m entry policy a[1]!
      let (no,hn) ← body doc m entry policy a[2]!
      let next : Policy := {safe := yes.safe.filter no.safe.contains,nulls := yes.nulls.filter no.nulls.contains}
      let after ← names next.safe
      let an ← names next.nulls
      let hy ← mkAppM ``Sem.Tv.ReadFlow.body_weaken
        #[doc,m,entry,before,bn,← names yes.safe,← names yes.nulls,after,an,a[1]!,
          ← checked (← obligation (← names yes.safe) after),← checked (← obligation (← names yes.nulls) an),hy]
      let hn ← mkAppM ``Sem.Tv.ReadFlow.body_weaken
        #[doc,m,entry,before,bn,← names no.safe,← names no.nulls,after,an,a[2]!,
          ← checked (← obligation (← names no.safe) after),← checked (← obligation (← names no.nulls) an),hn]
      return (next,← mkAppM ``Sem.Tv.ReadFlow.branch #[doc,m,entry,before,bn,after,an,cond,a[1]!,a[2]!,hy,hn])
    | kind =>
      let same ← match kind with
        | ``Sem.Ir.Stmt.checkNonnull =>
          let p ← reduce a[0]!
          unless p.isAppOf ``Sem.Ir.Place.local do throwError "read-flow nonnull place is not local"
          mkAppM ``Sem.Tv.ReadFlow.nonnull_same #[doc,m,p.appArg!]
        | ``Sem.Ir.Stmt.checkIndex => mkAppM ``Sem.Tv.ReadFlow.index_same #[doc,m,a[0]!,a[1]!]
        | ``Sem.Ir.Stmt.checkNewsize => mkAppM ``Sem.Tv.ReadFlow.newsize_same #[doc,m,a[0]!]
        | ``Sem.Ir.Stmt.checkDivisor => mkAppM ``Sem.Tv.ReadFlow.divisor_same #[doc,m,a[0]!]
        | ``Sem.Ir.Stmt.ret => mkAppM ``Sem.Tv.ReadFlow.ret_same #[doc,m,a[0]!]
        | ``Sem.Ir.Stmt.throw => mkAppM ``Sem.Tv.ReadFlow.throw_same #[doc,m,a[0]!]
        | _ => throwError "read-flow fallback needs a finite branch/assignment sequence"
      return (policy,← mkAppM ``Sem.Tv.ReadFlow.stationary #[doc,m,entry,before,bn,stmt,same])
end

/-- Additional checked route; it changes neither the IR nor the frame target. -/
def buildFrame (doc method entry : Expr) : MetaM Expr := do
  let mut params ← mkAppM ``Sem.Ir.Method.params #[method]
  let mut safe := #[]
  repeat
    params ← reduce params
    if params.isAppOf ``List.nil then break
    unless params.isAppOfArity ``List.cons 3 do throwError "invalid read-flow parameters"
    let param := params.getAppArgs[1]!
    let kind ← reduce (← mkAppM ``Sem.Ir.Param.kind #[param])
    unless kind.isConstOf ``Sem.Ir.ParamKind.marker do safe := safe.push (← literal (← mkAppM ``Sem.Ir.Param.name #[param]))
    params := params.getAppArgs[2]!
  let (last,proof) ← body doc method entry {safe} (← mkAppM ``Sem.Ir.Method.body #[method])
  let id ← mkAppM ``Sem.Ir.Method.id #[method]
  let found ← mkAppM ``Sem.findMethod #[doc,id]
  mkAppM ``Sem.Tv.ReadFlow.run_frame #[doc,entry,id,method,← names safe,← names last.safe,← names last.nulls,← mkEqRefl found,proof]

end AchatesProof.Tv.ReadFlow
