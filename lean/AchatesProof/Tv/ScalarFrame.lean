import AchatesProof.Tv.Loop
import AchatesProof.Tv.JdkScalarFrame

/-! A closed scalar call graph preserves the entire heap and statics, including
recursive calls and divergent loops. The syntactic certificates are untrusted
inputs checked by the kernel; an uncovered callee cannot be assumed pure. -/
namespace Sem.Tv
open Ir Lean.Order

/-- Whole-assignment reads may get stuck, but cannot change the heap or
statics. The actual place evaluator still checks its descriptor and address. -/
def readonlyAssignment : Ir.Expr → Bool
  | .load _ | .alen _ => true
  | _ => false

def readonlyValue (doc : Doc) (s : St) : Ir.Expr → Option Val
  | .load p => readPlace doc s p
  | e => evalE doc s e

theorem readonly_assign_map (doc : Doc) (s : St) (e : Ir.Expr)
    (h : readonlyAssignment e = true) :
    evalAssign doc s e = (readonlyValue doc s e).map (fun v => (s,v)) := by
  cases e <;> simp only [readonlyAssignment,Bool.false_eq_true] at h
  all_goals try contradiction
  case load p => cases hv : readPlace doc s p <;> simp [evalAssign,readonlyValue,hv]
  case alen p =>
    change (do return (s, ← evalE doc s (.alen p))) = (evalE doc s (.alen p)).map _
    cases evalE doc s (.alen p) <;> rfl

theorem readonly_not_call (e : Ir.Expr) (name : String) (narrow : Bool)
    (h : readonlyAssignment e = true) : callNode (.assign name e narrow) = none := by
  cases e <;> simp_all only [readonlyAssignment,Bool.false_eq_true,callNode]

mutual
  inductive ScalarStmt (doc : Doc) (covered : Method → Prop) : Stmt → Prop
    | assign (name : String) (e : Ir.Expr) (narrow : Bool) (h : scalarAssignment e = true) :
        ScalarStmt doc covered (.assign name e narrow)
    | read (name : String) (e : Ir.Expr) (narrow : Bool) (h : readonlyAssignment e = true) :
        ScalarStmt doc covered (.assign name e narrow)
    | check (e : Ir.Expr) : ScalarStmt doc covered (.checkDivisor e)
    | nonnull (p : Place) : ScalarStmt doc covered (.checkNonnull p)
    | index (p : Place) (e : Ir.Expr) : ScalarStmt doc covered (.checkIndex p e)
    | newsize (e : Ir.Expr) : ScalarStmt doc covered (.checkNewsize e)
    | ret (e : Option Ir.Expr) : ScalarStmt doc covered (.ret e)
    | throw (cls : String) : ScalarStmt doc covered (.throw cls)
    | ite (c : Cond) (yes no : List Stmt) (hy : ScalarStmts doc covered yes)
        (hn : ScalarStmts doc covered no) : ScalarStmt doc covered (.ite c yes no)
    | switch (e : Ir.Expr) (cs : List (List String × List Stmt)) (default : List Stmt)
        (hd : ScalarStmts doc covered default)
        (hc : ∀ keys body, (keys,body) ∈ cs → ScalarStmts doc covered body) :
        ScalarStmt doc covered (.switch e cs default)
    | block (id : Nat) (body : List Stmt) (hb : ScalarStmts doc covered body) :
        ScalarStmt doc covered (.block id body)
    | loop (id : Nat) (body : List Stmt) (hb : ScalarStmts doc covered body) :
        ScalarStmt doc covered (.loop id body)
    | brk (target : Nat) : ScalarStmt doc covered (.brk target)
    | cont (target : Nat) : ScalarStmt doc covered (.cont target)
    | outlined (id : Nat) : ScalarStmt doc covered (.outlined id)
    | call (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
        (callee : Method) (hn : callNode stmt = some (destination,target,args))
        (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee) :
        ScalarStmt doc covered stmt
    | jdk (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
        (hn : callNode stmt = some (destination,target,args))
        (absent : findMethod doc target = none) (frame : JdkScalarFrame target) :
        ScalarStmt doc covered stmt
  inductive ScalarStmts (doc : Doc) (covered : Method → Prop) : List Stmt → Prop
    | nil : ScalarStmts doc covered []
    | cons (stmt : Stmt) (rest : List Stmt) (hs : ScalarStmt doc covered stmt)
        (hr : ScalarStmts doc covered rest) : ScalarStmts doc covered (stmt::rest)
end

/-- Includes every outline, not just those the first entry happens to reach. -/
def ScalarMethod (doc : Doc) (covered : Method → Prop) (m : Method) : Prop :=
  ScalarStmts doc covered m.body ∧ ∀ o ∈ m.outlines, ScalarStmts doc covered o.body

/-- Goal-directed construction of a finite graph's closure certificate. The
predicate is fixed before any body proof is built, including a recursive one. -/
theorem certificate_nil {A : Type} (p : A → Prop) : ∀ a ∈ ([] : List A), p a := by
  intro a h; cases h

theorem certificate_cons {A : Type} (p : A → Prop) (a : A) (rest : List A)
    (head : p a) (tail : ∀ b ∈ rest, p b) : ∀ b ∈ a :: rest, p b := by
  intro b h
  rcases List.mem_cons.mp h with h | h
  · subst b; exact head
  · exact tail b h

theorem scalar_method (doc : Doc) (covered : Method → Prop) (m : Method)
    (body : ScalarStmts doc covered m.body)
    (outlines : ∀ o ∈ m.outlines, ScalarStmts doc covered o.body) :
    ScalarMethod doc covered m := ⟨body,outlines⟩

theorem scalar_cases_nil (doc : Doc) (covered : Method → Prop) :
    ∀ keys body, (keys,body) ∈ ([] : List (List String × List Stmt)) →
      ScalarStmts doc covered body := by
  intro keys body h; cases h

theorem scalar_cases_cons (doc : Doc) (covered : Method → Prop)
    (keys : List String) (body : List Stmt) (rest : List (List String × List Stmt))
    (head : ScalarStmts doc covered body)
    (tail : ∀ ks b, (ks,b) ∈ rest → ScalarStmts doc covered b) :
    ∀ ks b, (ks,b) ∈ (keys,body) :: rest → ScalarStmts doc covered b := by
  intro ks b h
  rcases List.mem_cons.mp h with h | h
  · cases h; exact head
  · exact tail ks b h

def PreservesMethod (s : St) (run : RunResult) : Prop :=
  ∀ heap statics value, run = .ok (.fine (heap,statics,value)) → heap = s.heap ∧ statics = s.statics

theorem preserves_admissible (s : St) : admissible (Preserves s) :=
  admissible_pi _ fun _ => admissible_pi _ fun _ => JResult.admissible_eq_ok _ _

theorem preservesMethod_admissible (s : St) : admissible (PreservesMethod s) :=
  admissible_pi _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
    JResult.admissible_eq_ok _ _

/-- Calls restore the caller's locals and widen a narrow return. Neither
operation can change the callee's heap or statics. -/
theorem finishCall_preserves (caller after : St) (destination : Option String) (v : Option Val)
    (h : after.heap = caller.heap ∧ after.statics = caller.statics) :
    Preserves caller (.ok (finishCall caller after destination v)) := by
  intro s c hs
  cases destination <;> cases v <;> simp only [finishCall] at hs
  all_goals cases hs <;> exact h

theorem callEntry_heap (doc : Doc) (caller calleeEntry : St) (m : Method) (vs : List Val)
    (he : callEntry doc caller m vs = some calleeEntry) :
    calleeEntry.heap = caller.heap ∧ calleeEntry.statics = caller.statics := by
  unfold callEntry at he
  obtain ⟨instanceCall,_,he⟩ := Option.bind_eq_some_iff.mp he
  have finish : (do
      let locals ← bindParams doc caller.heap true m.params vs
      pure (St.mk locals caller.heap caller.statics)) = some calleeEntry →
      calleeEntry.heap = caller.heap ∧ calleeEntry.statics = caller.statics := by
    intro h
    obtain ⟨locals,_,h⟩ := Option.bind_eq_some_iff.mp h
    cases h
    exact ⟨rfl,rfl⟩
  cases instanceCall with
  | false => exact finish he
  | true =>
    dsimp only at he
    simp only [ite_true] at he
    split at he
    · exact finish he
    · cases he

/-- One induction over the interpreter block for the closed scalar graph.
Every motive is conditional on a concrete syntax certificate. The call motive
is available for mutual recursion, so preservation does not assume termination. -/
theorem scalar_frame (doc : Doc) (covered : Method → Prop)
    (closed : ∀ m, covered m → ScalarMethod doc covered m) :
    ∀ m s body, covered m → ScalarStmts doc covered body →
      Preserves s (runStmts doc m s body) := by
  let bodies := fun (f : Method → St → List Stmt → JResult (Out (St × Compl))) =>
    ∀ m s body, covered m → ScalarStmts doc covered body → Preserves s (f m s body)
  let statements := fun (f : Method → St → Stmt → JResult (Out (St × Compl))) =>
    ∀ m s stmt, covered m → ScalarStmt doc covered stmt → Preserves s (f m s stmt)
  let loops := fun (f : Method → St → Nat → List Stmt → JResult (Out (St × Compl))) =>
    ∀ m s id body, covered m → ScalarStmts doc covered body → Preserves s (f m s id body)
  let methods := fun (f : St → Method → RunResult) =>
    ∀ s m, covered m → PreservesMethod s (f s m)
  apply runStmts.fixpoint_induct doc bodies statements loops methods
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun s =>
      admissible_pi_apply _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        preserves_admissible s
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun s =>
      admissible_pi_apply _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        preserves_admissible s
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun s =>
      admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
        admissible_pi _ fun _ => admissible_pi _ fun _ => preserves_admissible s
  · exact admissible_pi_apply _ fun s => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => preservesMethod_admissible s
  · intro fs ft ihs iht m s body hm hb
    cases hb with
    | nil => intro after c h; cases h; exact ⟨rfl,rfl⟩
    | cons stmt rest hs hr =>
      intro after c h
      obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases out with
      | stuck => cases hc
      | fine pair =>
        obtain ⟨middle,completion⟩ := pair
        have hp := iht m s stmt hm hs middle completion ho
        cases completion with
        | normal =>
          have hq := ihs m middle rest hm hr after c hc
          exact ⟨hq.1.trans hp.1,hq.2.trans hp.2⟩
        | brk target => cases hc; exact hp
        | cont target => cases hc; exact hp
        | ret value => cases hc; exact hp
  · intro fs fl fm ihs ihl ihm m s stmt hm hs
    cases hs with
    | assign name e narrow hscalar =>
      intro after completion h
      simp only [scalar_not_call e name narrow hscalar, scalar_assign_map doc s e hscalar] at h
      cases hv : evalE doc s e <;> simp only [hv] at h
      all_goals cases h <;> exact ⟨rfl,rfl⟩
    | read name e narrow hread =>
      intro after completion h
      simp only [readonly_not_call e name narrow hread, readonly_assign_map doc s e hread] at h
      cases hv : readonlyValue doc s e <;> simp only [hv] at h
      all_goals cases h <;> exact ⟨rfl,rfl⟩
    | check e =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalE doc s e with
      | none => simp only [he] at h; cases h
      | some v =>
        cases v <;> simp only [he] at h
        all_goals try cases h
        all_goals
          obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
          cases hu
          exact ⟨rfl,rfl⟩
    | nonnull p =>
      intro after completion h
      cases p <;> simp only [callNode] at h
      all_goals try cases h
      rename_i name
      cases hl : lookup s.locals name <;> simp only [hl] at h
      all_goals try cases h
      rename_i v
      cases v <;> simp only [] at h
      all_goals try cases h
      obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases hu
      exact ⟨rfl,rfl⟩
    | index p e =>
      intro after completion h
      simp only [callNode] at h
      cases ha : arrayAt s p <;> simp only [ha] at h
      all_goals try cases h
      rename_i triple
      obtain ⟨n,elem,a⟩ := triple
      cases hi : evalE doc s e <;> simp only [hi] at h
      all_goals try cases h
      rename_i v
      cases v <;> simp only [] at h
      all_goals try cases h
      obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases hu
      exact ⟨rfl,rfl⟩
    | newsize e =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalE doc s e <;> simp only [he] at h
      all_goals try cases h
      rename_i v
      cases v <;> simp only [] at h
      all_goals try cases h
      obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases hu
      exact ⟨rfl,rfl⟩
    | ret e =>
      intro after completion h
      simp only [callNode] at h
      cases e with
      | none => cases h; exact ⟨rfl,rfl⟩
      | some e =>
        cases he : evalE doc s e <;> simp only [he] at h
        all_goals cases h <;> exact ⟨rfl,rfl⟩
    | throw cls =>
      intro after completion h
      simp only [callNode] at h
      cases he : exnOf doc cls <;> simp only [he] at h <;> cases h
    | ite c yes no hy hn =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalC doc s c with
      | none => simp only [he] at h; cases h
      | some b =>
        cases b with
        | false => exact ihs m s no hm hn after completion (by simpa only [he, Bool.false_eq_true, ite_false, ite_true] using h)
        | true => exact ihs m s yes hm hy after completion (by simpa only [he, Bool.false_eq_true, ite_false, ite_true] using h)
    | switch e cs default hd hc =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalE doc s e with
      | none => simp only [he] at h; cases h
      | some v =>
        cases v <;> simp only [he] at h
        all_goals try cases h
        case int v =>
          cases hf : selectCase v default cs with
          | none => simp only [hf] at h; cases h
          | some body =>
            simp only [hf] at h
            rcases selectCase_mem v cs default body hf with hd' | ⟨keys,hmem⟩
            · subst body; exact ihs m s default hm hd after completion h
            · exact ihs m s body hm (hc keys body hmem) after completion h
    | block id body hb =>
      intro after completion h
      simp only [callNode] at h
      obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases out with
      | stuck => cases hc
      | fine pair =>
        obtain ⟨middle,c⟩ := pair
        have hp := ihs m s body hm hb middle c ho
        cases c <;> cases hc <;> exact hp
    | loop id body hb => exact ihl m s id body hm hb
    | brk target => intro after completion h; cases h; exact ⟨rfl,rfl⟩
    | cont target => intro after completion h; cases h; exact ⟨rfl,rfl⟩
    | outlined id =>
      intro after completion h
      simp only [callNode] at h
      cases ho : m.outlines.find? (fun o => o.id == id) with
      | none => simp only [ho] at h; cases h
      | some o =>
        simp only [ho] at h
        exact ihs m s o.body hm ((closed m hm).2 o (List.mem_of_find?_eq_some ho)) after completion h
    | jdk stmt destination target args hn absent frame =>
      intro after completion h
      simp only [hn] at h
      cases ha : evalArgs doc s args with
      | none => simp only [ha] at h; cases h
      | some vs =>
        simp only [ha,absent] at h
        obtain ⟨out,ho,hf⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
        cases out with
        | stuck => cases hf
        | fine pair =>
          obtain ⟨post,v⟩ := pair
          have same := frame s vs post v ho
          subst post
          exact finishCall_preserves s s destination v ⟨rfl,rfl⟩ after completion hf
    | call stmt destination target args callee hn hcallee hc =>
      intro after completion h
      simp only [hn] at h
      cases ha : evalArgs doc s args with
      | none => simp only [ha] at h; cases h
      | some vs =>
        simp only [ha,hcallee] at h
        cases he : callEntry doc s callee vs with
        | none => simp only [he] at h; cases h
        | some entry =>
          simp only [he] at h
          obtain ⟨out,ho,hf⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
          cases out with
          | stuck => cases hf
          | fine triple =>
            obtain ⟨heap,statics,v⟩ := triple
            have hp := ihm entry callee hc heap statics v ho
            have he := callEntry_heap doc s entry callee vs he
            exact finishCall_preserves s {s with heap,statics} destination v
              ⟨hp.1.trans he.1,hp.2.trans he.2⟩ after completion hf
  · intro fs fl ihs ihl m s id body hm hb after completion h
    obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
    cases out with
    | stuck => cases hc
    | fine pair =>
      obtain ⟨middle,c⟩ := pair
      have hp := ihs m s body hm hb middle c ho
      have again : fl m middle id body = .ok (.fine (after,completion)) →
          after.heap = s.heap ∧ after.statics = s.statics := by
        intro h
        have hq := ihl m middle id body hm hb after completion h
        exact ⟨hq.1.trans hp.1,hq.2.trans hp.2⟩
      cases c with
      | normal => exact again hc
      | cont target =>
        change (if target == id then fl m middle id body else .ok (.fine (middle,.cont target))) =
          .ok (.fine (after,completion)) at hc
        split at hc
        · exact again hc
        · cases hc; exact hp
      | brk target => cases hc; exact hp
      | ret value => cases hc; exact hp
  · intro fs ihs s m hm heap statics value h
    obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
    cases out with
    | stuck => cases hc
    | fine pair =>
      obtain ⟨middle,c⟩ := pair
      have hp := ihs m s m.body hm (closed m hm).1 middle c ho
      cases c <;> try cases hc
      case ret v =>
        change (if returnOk doc middle m v then .ok (.fine (middle.heap,middle.statics,v))
          else .ok .stuck : RunResult) = .ok (.fine (heap,statics,value)) at hc
        split at hc <;> cases hc
        exact hp

/-- The method's own certificate, including recursive callees, proves both
clauses of `keepsReads` for every entry, even one that cannot be decoded. -/
theorem scalar_keepsReads (doc : Doc) (covered : Method → Prop)
    (closed : ∀ m, covered m → ScalarMethod doc covered m) (m : Method) (id : String)
    (hm : findMethod doc id = some (.lifted m)) (hc : covered m) (e : Entry) :
    keepsReads doc id e (run doc id e.args e.heap e.statics) :=
  keepsReads_of_body doc id m hm (fun s => scalar_frame doc covered closed m s m.body hc
    (closed m hc).1) e

/-- An active ID and its first-match record are both needed to use a frame. -/
def scalarScope (doc : Doc) (active : List String) (m : Method) : Prop :=
  m.id ∈ active ∧ findMethod doc m.id = some (.lifted m)

def ScalarRow (doc : Doc) (active : List String) (id : String) : Prop :=
  ∀ m, findMethod doc id = some (.lifted m) → ScalarMethod doc (scalarScope doc active) m

def ScalarRows (doc : Doc) (active part : List String) : Prop :=
  ∀ id ∈ part, ScalarRow doc active id

theorem scalarScope_member (doc : Doc) (active : List String) (id : String) (m : Method)
    (name : m.id = id) (selected : findMethod doc id = some (.lifted m))
    (member : active.contains id = true) : scalarScope doc active m := by
  unfold scalarScope
  rw [name]
  exact ⟨List.contains_iff_mem.mp member, selected⟩

theorem scalarRow_lifted (doc : Doc) (active : List String) (id : String) (m : Method)
    (selected : findMethod doc id = some (.lifted m))
    (row : ScalarMethod doc (scalarScope doc active) m) : ScalarRow doc active id := by
  intro other found
  rw [selected] at found
  cases found
  exact row

theorem scalarRow_absent (doc : Doc) (active : List String) (id : String)
    (absent : findMethod doc id = none) : ScalarRow doc active id := by
  intro m found
  rw [absent] at found
  cases found

theorem scalarRows_flatten (doc : Doc) (active : List String) (parts : List (List String))
    (rows : ∀ part ∈ parts, ScalarRows doc active part) :
    ScalarRows doc active parts.flatten := by
  intro id member
  obtain ⟨part, hin, hid⟩ := List.mem_flatten.mp member
  exact rows part hin id hid

theorem scalarRows_frame (doc : Doc) (active : List String) (rows : ScalarRows doc active active)
    (m : Method) (member : scalarScope doc active m) :
    ∀ s, Preserves s (runStmts doc m s m.body) := by
  have closed (callee : Method) (hc : scalarScope doc active callee) :
      ScalarMethod doc (scalarScope doc active) callee :=
    rows callee.id hc.1 callee hc.2
  exact fun s => scalar_frame doc (scalarScope doc active) closed m s m.body member (closed m member).1

end Sem.Tv
