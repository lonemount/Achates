import AchatesProof.Tv.Boundary

namespace Sem.Tv
open Ir

/-- The scalar stage changes local bindings only. This property also covers
invalid entries and stuck executions, for the independent `keepsReads` conjunct. -/
def Preserves (s : St) (run : JResult (Out (St × Compl))) : Prop :=
  ∀ after completion, run = .ok (.fine (after,completion)) →
    after.heap = s.heap ∧ after.statics = s.statics

theorem preserves_nil (doc : Doc) (m : Method) (s : St) :
    Preserves s (runStmts doc m s []) := by
  rw [tv_stmts_nil]
  intro after c h
  cases h
  exact ⟨rfl,rfl⟩

theorem preserves_cons (doc : Doc) (m : Method) (stmt : Stmt) (rest : List Stmt)
    (hs : ∀ s, Preserves s (runStmt doc m s stmt))
    (hr : ∀ s, Preserves s (runStmts doc m s rest)) (s : St) :
    Preserves s (runStmts doc m s (stmt::rest)) := by
  intro after completion h
  rw [tv_stmts_cons] at h
  obtain ⟨out, ho, hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
  cases out with
  | stuck => cases hc
  | fine pair =>
    obtain ⟨middle,c⟩ := pair
    have hp := hs s middle c ho
    cases c with
    | normal =>
      have ht := hr middle after completion hc
      exact ⟨ht.1.trans hp.1,ht.2.trans hp.2⟩
    | brk target => cases hc; exact hp
    | cont target => cases hc; exact hp
    | ret value => cases hc; exact hp

theorem scalar_assign_map (doc : Doc) (s : St) (e : Ir.Expr)
    (h : scalarAssignment e = true) :
    evalAssign doc s e = (evalE doc s e).map (s, ·) := by
  cases e <;> simp only [scalarAssignment, Bool.false_eq_true] at h
  all_goals try contradiction
  case load p =>
    cases p <;> simp only [Bool.false_eq_true] at h
    all_goals try contradiction
    case «local» name =>
      change (do return (s, ← lookup s.locals name)) = (lookup s.locals name).map (s, ·)
      cases lookup s.locals name <;> rfl
  all_goals simp only [evalAssign]; cases evalE doc s _ <;> rfl

theorem preserves_assign (doc : Doc) (m : Method) (name : String) (e : Ir.Expr)
    (narrow : Bool) (h : scalarAssignment e = true) (s : St) :
    Preserves s (runStmt doc m s (.assign name e narrow)) := by
  intro after completion he
  rw [runStmt.eq_def, scalar_not_call e name narrow h] at he
  simp only [scalar_assign_map doc s e h] at he
  cases hv : evalE doc s e with
  | none => simp only [hv] at he; cases he
  | some v => simp only [hv] at he; cases he; exact ⟨rfl,rfl⟩

theorem preserves_check (doc : Doc) (m : Method) (e : Ir.Expr) (s : St) :
    Preserves s (runStmt doc m s (.checkDivisor e)) := by
  intro after completion h
  rw [runStmt.eq_def] at h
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

theorem preserves_return (doc : Doc) (m : Method) (e : Option Ir.Expr) (s : St) :
    Preserves s (runStmt doc m s (.ret e)) := by
  intro after completion h
  cases e with
  | none => rw [return_void_eq] at h; cases h; exact ⟨rfl,rfl⟩
  | some e =>
    rw [runStmt.eq_def] at h
    simp only [callNode] at h
    cases he : evalE doc s e with
    | none => simp only [he] at h; cases h
    | some v => simp only [he] at h; cases h; exact ⟨rfl,rfl⟩

theorem preserves_throw (doc : Doc) (m : Method) (cls : String) (s : St) :
    Preserves s (runStmt doc m s (.throw cls)) := by
  intro after completion h
  rw [runStmt.eq_def] at h
  simp only [callNode] at h
  cases he : exnOf doc cls <;> simp only [he] at h <;> cases h

theorem preserves_if (doc : Doc) (m : Method) (c : Cond) (yes no : List Stmt)
    (hy : ∀ s, Preserves s (runStmts doc m s yes))
    (hn : ∀ s, Preserves s (runStmts doc m s no)) (s : St) :
    Preserves s (runStmt doc m s (.ite c yes no)) := by
  intro after completion h
  rw [runStmt.eq_def] at h
  simp only [callNode] at h
  cases hc : evalC doc s c with
  | none => simp only [hc] at h; cases h
  | some b =>
    cases b
    · exact hn s after completion (by simpa only [hc, Bool.false_eq_true, ite_false] using h)
    · exact hy s after completion (by simpa only [hc, ite_true] using h)

theorem selectCase_mem (v : JInt) (cs : List (List String × List Stmt)) (default body : List Stmt)
    (h : selectCase v default cs = some body) : body = default ∨ ∃ keys, (keys,body) ∈ cs := by
  induction cs with
  | nil => exact Or.inl (Option.some.inj h).symm
  | cons c cs ih =>
    obtain ⟨keys,branch⟩ := c
    simp only [selectCase] at h
    cases hp : caseKeys keys with
    | none => change (do let ks ← caseKeys keys; if ks.contains v then some branch else selectCase v default cs) = some body at h
              rw [hp] at h; cases h
    | some ks =>
      change (do let ks ← caseKeys keys; if ks.contains v then some branch else selectCase v default cs) = some body at h
      rw [hp] at h
      change (if ks.contains v then some branch else selectCase v default cs) = some body at h
      split at h
      · cases h; exact Or.inr ⟨keys,by simp⟩
      · rcases ih h with hd | ⟨key,hmem⟩
        · exact Or.inl hd
        · exact Or.inr ⟨key,List.mem_cons_of_mem _ hmem⟩

theorem preserves_switch (doc : Doc) (m : Method) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default : List Stmt)
    (hd : ∀ s, Preserves s (runStmts doc m s default))
    (hc : ∀ keys body, (keys,body) ∈ cs → ∀ s, Preserves s (runStmts doc m s body)) (s : St) :
    Preserves s (runStmt doc m s (.switch e cs default)) := by
  intro after completion h
  rw [runStmt.eq_def] at h
  simp only [callNode] at h
  cases he : evalE doc s e with
  | none => simp only [he] at h; cases h
  | some v =>
    cases v <;> simp only [he] at h
    all_goals try cases h
    case int v =>
      cases hs : selectCase v default cs with
      | none => simp only [hs] at h; cases h
      | some body =>
        simp only [hs] at h
        rcases selectCase_mem v cs default body hs with hd' | ⟨keys,hmem⟩
        · subst body; exact hd s after completion h
        · exact hc keys body hmem s after completion h

theorem preserves_block (doc : Doc) (m : Method) (id : Nat) (body : List Stmt)
    (hb : ∀ s, Preserves s (runStmts doc m s body)) (s : St) :
    Preserves s (runStmt doc m s (.block id body)) := by
  intro after completion h
  rw [runStmt.eq_def] at h
  simp only [callNode] at h
  obtain ⟨out,ho,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp h
  cases out with
  | stuck => cases hc
  | fine pair =>
    obtain ⟨middle,c⟩ := pair
    have hp := hb s middle c ho
    cases c <;> cases hc <;> exact hp

theorem preserves_break (doc : Doc) (m : Method) (target : Nat) (s : St) :
    Preserves s (runStmt doc m s (.brk target)) := by
  rw [break_eq]
  intro after completion h
  cases h
  exact ⟨rfl,rfl⟩

/-- A single body-preservation proof discharges `keepsReads` for every entry,
including values that fail argument decoding. No property of `A` is needed. -/
theorem keepsReads_of_body (doc : Doc) (id : String) (m : Method)
    (hm : findMethod doc id = some (.lifted m))
    (hb : ∀ s, Preserves s (runStmts doc m s m.body)) (e : Entry) :
    keepsReads doc id e (run doc id e.args e.heap e.statics) := by
  simp only [run, hm]
  cases hl : bindParams doc e.heap false m.params e.args with
  | none => trivial
  | some locals =>
    dsimp only
    rw [tv_method]
    cases hr : runStmts doc m { locals, heap := e.heap, statics := e.statics } m.body with
    | div => trivial
    | throw exn => trivial
    | ok out =>
      cases out with
      | stuck => trivial
      | fine pair =>
        obtain ⟨s,c⟩ := pair
        have hh := (hb _ s c hr).1
        cases c <;> try trivial
        case ret v =>
          dsimp
          split
          · simp only [keepsReads, hh]; exact ⟨by intros; trivial, by intros; trivial⟩
          · trivial

theorem preserves_cases_nil (doc : Doc) (m : Method) :
    ∀ keys body, (keys,body) ∈ ([] : List (List String × List Stmt)) →
      ∀ s, Preserves s (runStmts doc m s body) := by simp

theorem preserves_cases_cons (doc : Doc) (m : Method)
    (keys : List String) (body : List Stmt) (rest : List (List String × List Stmt))
    (hb : ∀ s, Preserves s (runStmts doc m s body))
    (hr : ∀ keys body, (keys,body) ∈ rest → ∀ s, Preserves s (runStmts doc m s body)) :
    ∀ keys' body', (keys',body') ∈ (keys,body)::rest →
      ∀ s, Preserves s (runStmts doc m s body') := by
  intro keys' body' h
  rcases List.mem_cons.mp h with h | h
  · cases h; exact hb
  · exact hr keys' body' h

end Sem.Tv
