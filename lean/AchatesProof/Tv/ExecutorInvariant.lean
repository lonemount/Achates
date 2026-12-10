import AchatesProof.Tv.Preserve

/-! A heap invariant through the whole interpreter block. The certificates
contain one obligation per effect or call boundary, never a hypothesis about
the rest of a method. All outlines and recursive callees belong to the same
closed graph. The invariant may retain original identities, local provenance,
read slots and value objects; it need not assert that the heap is unchanged. -/
namespace Sem.Tv
open Ir Lean.Order

/-- A return additionally establishes the method's heap-indexed value fact. -/
def CompletionInv (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (m : Method) (s : St) (c : Compl) : Prop :=
  inv m s ∧ match c with
    | .ret v => returned m s.heap s.statics v
    | _ => True

def ExecInv (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (m : Method) (run : JResult (Out (St × Compl))) : Prop :=
  ∀ s c, run = .ok (.fine (s,c)) → CompletionInv inv returned m s c

/-- Callee locals are private. Only their existence, the resulting heap and
statics, and the actual returned value cross the method boundary. -/
def MethodInv (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (m : Method) (run : RunResult) : Prop :=
  ∀ heap statics value, run = .ok (.fine (heap,statics,value)) →
    (∃ locals, inv m ⟨locals,heap,statics⟩) ∧ returned m heap statics value

theorem execInv_admissible (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) :
    admissible (ExecInv inv returned m) :=
  admissible_pi _ fun _ => admissible_pi _ fun _ => JResult.admissible_eq_ok _ _

theorem methodInv_admissible (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) :
    admissible (MethodInv inv returned m) :=
  admissible_pi _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
    JResult.admissible_eq_ok _ _

mutual
  inductive InvariantStmt (doc : Doc) (covered : Method → Prop)
      (inv : Method → St → Prop)
      (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) : Stmt → Prop
    | assign (name : String) (e : Ir.Expr) (narrow : Bool)
        (hn : callNode (.assign name e narrow) = none)
        (step : ∀ s, inv m s → ∀ after v, evalAssign doc s e = some (after,v) →
          inv m (after.bind name v)) :
        InvariantStmt doc covered inv returned m (.assign name e narrow)
    | store (p : Place) (e : Ir.Expr)
        (step : ∀ s, inv m s → ∀ v after, evalE doc s e = some v →
          storePlace doc s p v = some after → inv m after) :
        InvariantStmt doc covered inv returned m (.store p e)
    | divisor (e : Ir.Expr) : InvariantStmt doc covered inv returned m (.checkDivisor e)
    | nonnull (p : Place) : InvariantStmt doc covered inv returned m (.checkNonnull p)
    | index (p : Place) (e : Ir.Expr) : InvariantStmt doc covered inv returned m (.checkIndex p e)
    | newsize (e : Ir.Expr) : InvariantStmt doc covered inv returned m (.checkNewsize e)
    | ret (e : Option Ir.Expr)
        (value : ∀ s, inv m s → ∀ v, e.mapM (evalE doc s) = some v →
          returned m s.heap s.statics v) :
        InvariantStmt doc covered inv returned m (.ret e)
    | throw (cls : String) : InvariantStmt doc covered inv returned m (.throw cls)
    | ite (c : Cond) (yes no : List Stmt)
        (hy : InvariantStmts doc covered inv returned m yes)
        (hn : InvariantStmts doc covered inv returned m no) :
        InvariantStmt doc covered inv returned m (.ite c yes no)
    | switch (e : Ir.Expr) (cs : List (List String × List Stmt)) (default : List Stmt)
        (hd : InvariantStmts doc covered inv returned m default)
        (hc : ∀ keys body, (keys,body) ∈ cs → InvariantStmts doc covered inv returned m body) :
        InvariantStmt doc covered inv returned m (.switch e cs default)
    | block (id : Nat) (body : List Stmt) (hb : InvariantStmts doc covered inv returned m body) :
        InvariantStmt doc covered inv returned m (.block id body)
    | loop (id : Nat) (body : List Stmt) (hb : InvariantStmts doc covered inv returned m body) :
        InvariantStmt doc covered inv returned m (.loop id body)
    | brk (target : Nat) : InvariantStmt doc covered inv returned m (.brk target)
    | cont (target : Nat) : InvariantStmt doc covered inv returned m (.cont target)
    | outlined (id : Nat) : InvariantStmt doc covered inv returned m (.outlined id)
    | external (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
        (hn : callNode stmt = some (destination,target,args))
        (absent : findMethod doc target = none)
        (step : ∀ s, inv m s → ∀ vs post value, evalArgs doc s args = some vs →
          runJdk s target vs = .ok (.fine (post,value)) →
          ExecInv inv returned m (.ok (finishCall s post destination value))) :
        InvariantStmt doc covered inv returned m stmt
    | call (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
        (callee : Method) (hn : callNode stmt = some (destination,target,args))
        (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee)
        (entry : ∀ s, inv m s → ∀ vs start, evalArgs doc s args = some vs →
          callEntry doc s callee vs = some start → inv callee start)
        (exit : ∀ s, inv m s → ∀ locals heap statics value,
          inv callee ⟨locals,heap,statics⟩ → returned callee heap statics value →
          ExecInv inv returned m (.ok (finishCall s {s with heap,statics} destination value))) :
        InvariantStmt doc covered inv returned m stmt
  inductive InvariantStmts (doc : Doc) (covered : Method → Prop)
      (inv : Method → St → Prop)
      (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) : List Stmt → Prop
    | nil : InvariantStmts doc covered inv returned m []
    | cons (stmt : Stmt) (rest : List Stmt)
        (hs : InvariantStmt doc covered inv returned m stmt)
        (hr : InvariantStmts doc covered inv returned m rest) :
        InvariantStmts doc covered inv returned m (stmt::rest)
end

def InvariantMethod (doc : Doc) (covered : Method → Prop)
    (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop) (m : Method) : Prop :=
  InvariantStmts doc covered inv returned m m.body ∧
    ∀ o ∈ m.outlines, InvariantStmts doc covered inv returned m o.body

/-- One least-fixed-point induction, shared by the closed method graph.
Successful states satisfy the invariant even if other entries get stuck,
throw or diverge. In particular this is not an induction on a terminating
call tree or a hypothesis that a recursive callee already preserves heaps. -/
theorem executor_invariant (doc : Doc) (covered : Method → Prop)
    (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (closed : ∀ m, covered m → InvariantMethod doc covered inv returned m) :
    ∀ m s body, covered m → inv m s → InvariantStmts doc covered inv returned m body →
      ExecInv inv returned m (runStmts doc m s body) := by
  let bodies := fun (f : Method → St → List Stmt → JResult (Out (St × Compl))) =>
    ∀ m s body, covered m → inv m s → InvariantStmts doc covered inv returned m body →
      ExecInv inv returned m (f m s body)
  let statements := fun (f : Method → St → Stmt → JResult (Out (St × Compl))) =>
    ∀ m s stmt, covered m → inv m s → InvariantStmt doc covered inv returned m stmt →
      ExecInv inv returned m (f m s stmt)
  let loops := fun (f : Method → St → Nat → List Stmt → JResult (Out (St × Compl))) =>
    ∀ m s id body, covered m → inv m s → InvariantStmts doc covered inv returned m body →
      ExecInv inv returned m (f m s id body)
  let methods := fun (f : St → Method → RunResult) =>
    ∀ s m, covered m → inv m s → MethodInv inv returned m (f s m)
  apply runStmts.fixpoint_induct doc bodies statements loops methods
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi_apply _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        admissible_pi _ fun _ => execInv_admissible inv returned _
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi_apply _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        admissible_pi _ fun _ => execInv_admissible inv returned _
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
        admissible_pi _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
          execInv_admissible inv returned _
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => admissible_pi _ fun _ => methodInv_admissible inv returned _
  · intro fs ft ihs iht m s body hm hi hb
    cases hb with
    | nil => intro after c h; cases h; exact ⟨hi,True.intro⟩
    | cons stmt rest hs hr =>
      intro after c h
      obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases out with
      | stuck => cases hc
      | fine pair =>
        obtain ⟨middle,completion⟩ := pair
        have hp := iht m s stmt hm hi hs middle completion ho
        cases completion with
        | normal => exact ihs m middle rest hm hp.1 hr after c hc
        | brk target => cases hc; exact hp
        | cont target => cases hc; exact hp
        | ret value => cases hc; exact hp
  · intro fs fl fm ihs ihl ihm m s stmt hm hi hs
    cases hs with
    | assign name e narrow hn step =>
      intro after completion h
      simp only [hn] at h
      cases he : evalAssign doc s e with
      | none => simp only [he] at h; cases h
      | some pair =>
        obtain ⟨next,v⟩ := pair
        simp only [he] at h
        cases h
        exact ⟨step s hi next v he,True.intro⟩
    | store p e step =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalE doc s e >>= storePlace doc s p with
      | none => simp only [he] at h; cases h
      | some next =>
        simp only [he] at h
        cases h
        obtain ⟨v,hv,hp⟩ := Option.bind_eq_some_iff.mp he
        exact ⟨step s hi v after hv hp,True.intro⟩
    | divisor e =>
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
          exact ⟨hi,True.intro⟩
    | nonnull p =>
      intro after completion h
      simp only [callNode] at h
      cases p <;> try cases h
      case «local» name =>
        cases he : lookup s.locals name with
        | none => simp only [he] at h; cases h
        | some v =>
          cases v <;> simp only [he] at h
          all_goals try cases h
          case ref r =>
            obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
            cases hu
            exact ⟨hi,True.intro⟩
    | index p e =>
      intro after completion h
      simp only [callNode] at h
      cases ha : arrayAt s p with
      | none => simp only [ha] at h; cases h
      | some triple =>
        obtain ⟨id,ty,a⟩ := triple
        cases he : evalE doc s e with
        | none => simp only [ha,he] at h; cases h
        | some v =>
          cases v <;> simp only [ha,he] at h
          all_goals try cases h
          case int i =>
            obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
            cases hu
            exact ⟨hi,True.intro⟩
    | newsize e =>
      intro after completion h
      simp only [callNode] at h
      cases he : evalE doc s e with
      | none => simp only [he] at h; cases h
      | some v =>
        cases v <;> simp only [he] at h
        all_goals try cases h
        case int n =>
          obtain ⟨u,_,hu⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
          cases hu
          exact ⟨hi,True.intro⟩
    | ret e value =>
      intro after completion h
      simp only [callNode] at h
      cases e with
      | none => cases h; exact ⟨hi,value s hi none rfl⟩
      | some e =>
        cases he : evalE doc s e with
        | none => simp only [he] at h; cases h
        | some v =>
          simp only [he] at h
          cases h
          exact ⟨hi,value s hi (some v) (by simp [Option.mapM,he])⟩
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
        | false => exact ihs m s no hm hi hn after completion (by simpa only [he,Bool.false_eq_true,ite_false] using h)
        | true => exact ihs m s yes hm hi hy after completion (by simpa only [he,ite_true] using h)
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
            · subst body; exact ihs m s default hm hi hd after completion h
            · exact ihs m s body hm hi (hc keys body hmem) after completion h
    | block id body hb =>
      intro after completion h
      simp only [callNode] at h
      obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
      cases out with
      | stuck => cases hc
      | fine pair =>
        obtain ⟨middle,c⟩ := pair
        have hp := ihs m s body hm hi hb middle c ho
        cases c with
        | brk target =>
          cases hc
          cases he : target == id <;> simpa only [CompletionInv,he,Bool.false_eq_true,ite_true,ite_false] using hp
        | normal => cases hc; exact hp
        | cont target => cases hc; exact hp
        | ret value => cases hc; exact hp
    | loop id body hb => exact ihl m s id body hm hi hb
    | brk target => intro after completion h; cases h; exact ⟨hi,True.intro⟩
    | cont target => intro after completion h; cases h; exact ⟨hi,True.intro⟩
    | outlined id =>
      intro after completion h
      simp only [callNode] at h
      cases ho : m.outlines.find? (fun o => o.id == id) with
      | none => simp only [ho] at h; cases h
      | some o =>
        simp only [ho] at h
        exact ihs m s o.body hm hi ((closed m hm).2 o (List.mem_of_find?_eq_some ho)) after completion h
    | external stmt destination target args hn absent step =>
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
          obtain ⟨post,value⟩ := pair
          exact step s hi vs post value ha ho after completion hf
    | call stmt destination target args callee hn hcallee hc entry exit =>
      intro after completion h
      simp only [hn] at h
      cases ha : evalArgs doc s args with
      | none => simp only [ha] at h; cases h
      | some vs =>
        simp only [ha,hcallee] at h
        cases he : callEntry doc s callee vs with
        | none => simp only [he] at h; cases h
        | some start =>
          simp only [he] at h
          obtain ⟨out,ho,hf⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
          cases out with
          | stuck => cases hf
          | fine triple =>
            obtain ⟨heap,statics,v⟩ := triple
            obtain ⟨⟨locals,hstate⟩,hvalue⟩ := ihm start callee hc (entry s hi vs start ha he) heap statics v ho
            exact exit s hi locals heap statics v hstate hvalue after completion hf
  · intro fs fl ihs ihl m s id body hm hi hb after completion h
    obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
    cases out with
    | stuck => cases hc
    | fine pair =>
      obtain ⟨middle,c⟩ := pair
      have hp := ihs m s body hm hi hb middle c ho
      have again : fl m middle id body = .ok (.fine (after,completion)) →
          CompletionInv inv returned m after completion :=
        fun h => ihl m middle id body hm hp.1 hb after completion h
      cases c with
      | normal => exact again hc
      | cont target =>
        change (if target == id then fl m middle id body else .ok (.fine (middle,.cont target))) =
          .ok (.fine (after,completion)) at hc
        split at hc
        · exact again hc
        · cases hc; exact hp
      | brk target =>
        cases hc
        cases he : target == id <;> simpa only [CompletionInv,he,Bool.false_eq_true,ite_true,ite_false] using hp
      | ret value => cases hc; exact hp
  · intro fs ihs s m hm hi heap statics value h
    obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
    cases out with
    | stuck => cases hc
    | fine pair =>
      obtain ⟨middle,c⟩ := pair
      have hp := ihs m s m.body hm hi (closed m hm).1 middle c ho
      cases c <;> try cases hc
      case ret v =>
        change (if returnOk doc middle m v then .ok (.fine (middle.heap,middle.statics,v))
          else .ok .stuck : RunResult) = .ok (.fine (heap,statics,value)) at hc
        split at hc <;> cases hc
        exact ⟨⟨middle.locals,hp.1⟩,hp.2⟩

theorem executor_method_invariant (doc : Doc) (covered : Method → Prop)
    (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (closed : ∀ m, covered m → InvariantMethod doc covered inv returned m)
    (m : Method) (s : St) (hc : covered m) (hi : inv m s) :
    MethodInv inv returned m (runMethod doc s m) := by
  intro heap statics value h
  rw [runMethod.eq_1] at h
  obtain ⟨out,ho,hf⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
  cases out with
  | stuck => cases hf
  | fine pair =>
    obtain ⟨middle,c⟩ := pair
    have hp := executor_invariant doc covered inv returned closed m s m.body hc hi
      (closed m hc).1 middle c ho
    cases c <;> try cases hf
    case ret v =>
      change (if returnOk doc middle m v then .ok (.fine (middle.heap,middle.statics,v))
        else .ok .stuck : RunResult) = .ok (.fine (heap,statics,value)) at hf
      split at hf <;> cases hf
      exact ⟨⟨middle.locals,hp.1⟩,hp.2⟩

end Sem.Tv
