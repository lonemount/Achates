import AchatesExec.Sem
import AchatesProof.Result
import AchatesProof.SealedEquations

/-! Scalar simulation and per-node proofs for the acyclic stage of translation
validation. The two directions prove equality of executions with the emitted
text. Sealed equations are used only at the checked-division boundary. -/
namespace Sem
open Ir

/-- Updating an environment has exactly the observations of shadowing it, even
when a supplied raw environment contains duplicate names. -/
theorem lookup_setLocal (name : String) (value : Val) (locals : Locals) (key : String) :
    lookup (setLocal name value locals) key = lookup ((name, value) :: locals) key := by
  induction locals with
  | nil => rfl
  | cons pair rest ih =>
    obtain ⟨k, v⟩ := pair
    by_cases hn : k = name <;> by_cases hk : k = key <;> by_cases hnk : name = key <;>
      simp_all [setLocal, lookup]

theorem lookup_bind (s : St) (name : String) (value : Val) (key : String) :
    lookup (s.bind name value).locals key = lookup ((name, value) :: s.locals) key :=
  lookup_setLocal name value s.locals key

@[simp] theorem tv_pure {α : Type} (a : α) : (pure a : JResult α) = .ok a := rfl

/-- At a scalar program point, every model name denotes its IR local's value.
`names` contains the current let bindings, including shadowed parameters. -/
def Sim (_doc : Doc) (s : St) (names : List (String × Val)) : Prop :=
  ∀ name value, lookup names name = some value → lookup s.locals name = some value

theorem sim_entry (doc : Doc) (s : St) : Sim doc s s.locals := by
  intro name value h
  exact h

theorem sim_nil (doc : Doc) (s : St) : Sim doc s [] := by
  intro name value h
  cases h

/-- A join needs only the names its continuation reads. -/
theorem sim_cons (doc : Doc) (s : St) (names : Locals) (name : String) (value : Val)
    (h : lookup s.locals name = some value) (hs : Sim doc s names) :
    Sim doc s ((name, value) :: names) := by
  intro key v hv
  by_cases he : name = key
  · subst key
    have : value = v := by simpa [lookup] using hv
    subst v
    exact h
  · exact hs key v (by simpa [lookup, he] using hv)

theorem sim_assign (doc : Doc) (s : St) (names : List (String × Val))
    (h : Sim doc s names) (name : String) (value : Val) :
    Sim doc (s.bind name value) ((name, value) :: names) := by
  intro key v hv
  rw [lookup_bind]
  by_cases he : name = key
  · subst key
    simpa [lookup] using hv
  · have hx : lookup names key = some v := by simpa [lookup, he] using hv
    simpa [lookup, he] using h key v hx

/-- A scalar continuation may be proved for arbitrary locals satisfying its
simulation invariant. Its actual locals then instantiate that proof; the heap
and statics are retained exactly. This keeps update history out of the walk. -/
theorem sim_locals (doc : Doc) (s : St) (names : Locals) (p : St → Prop)
    (hs : Sim doc s names)
    (hk : ∀ locals, Sim doc { s with locals := locals } names →
      p { s with locals := locals }) : p s :=
  hk s.locals hs

/-- Replace the first pair of `name` in place; the list's order and the other pairs are kept. -/
def replaceName (name : String) (value : Val) : List (String × Val) → List (String × Val)
  | [] => [(name, value)]
  | (k, w) :: rest => if k == name then (name, value) :: rest else (k, w) :: replaceName name value rest

-- Keep the review's proof text verbatim; this Lean version unfolds find? in lookup.
set_option linter.unusedSimpArgs false in
theorem lookup_cons_eq (k key : String) (w : Val) (rest : List (String × Val)) (h : k = key) :
    lookup ((k, w) :: rest) key = some w := by
  subst h; simp [lookup, List.find?_cons]

set_option linter.unusedSimpArgs false in
theorem lookup_cons_ne (k key : String) (w : Val) (rest : List (String × Val)) (h : k ≠ key) :
    lookup ((k, w) :: rest) key = lookup rest key := by
  simp [lookup, List.find?_cons, h]

theorem lookup_replaceName (name : String) (value : Val) (names : List (String × Val))
    (key : String) (v : Val) (h : lookup (replaceName name value names) key = some v) :
    lookup ((name, value) :: names) key = some v := by
  induction names with
  | nil => simpa [replaceName] using h
  | cons kw rest ih =>
    obtain ⟨k, w⟩ := kw
    by_cases hk : k = name
    · subst hk
      have e : replaceName k value ((k, w) :: rest) = (k, value) :: rest := by simp [replaceName]
      rw [e] at h
      by_cases hn : k = key
      · rw [lookup_cons_eq k key value rest hn] at h
        rw [lookup_cons_eq k key value ((k, w) :: rest) hn]; exact h
      · rw [lookup_cons_ne k key value rest hn] at h
        rw [lookup_cons_ne k key value ((k, w) :: rest) hn, lookup_cons_ne k key w rest hn]; exact h
    · have e : replaceName name value ((k, w) :: rest) = (k, w) :: replaceName name value rest := by
        simp [replaceName, hk]
      rw [e] at h
      by_cases hn : k = key
      · rw [lookup_cons_eq k key w (replaceName name value rest) hn] at h
        have hm : name ≠ key := fun e' => hk (hn.trans e'.symm)
        rw [lookup_cons_ne name key value ((k, w) :: rest) hm, lookup_cons_eq k key w rest hn]; exact h
      · rw [lookup_cons_ne k key w (replaceName name value rest) hn] at h
        have := ih h
        by_cases hm : name = key
        · rw [lookup_cons_eq name key value rest hm] at this
          rw [lookup_cons_eq name key value ((k, w) :: rest) hm]; exact this
        · rw [lookup_cons_ne name key value rest hm] at this
          rw [lookup_cons_ne name key value ((k, w) :: rest) hm, lookup_cons_ne k key w rest hn]; exact this

/-- After a shadowing assignment, keep the live names in place instead of projecting them one by one. -/
theorem sim_replace (doc : Doc) (s : St) (names : List (String × Val)) (name : String) (value : Val)
    (hs : Sim doc s ((name, value) :: names)) : Sim doc s (replaceName name value names) :=
  fun key v hv => hs key v (lookup_replaceName name value names key v hv)

theorem tv_stmts_nil (doc : Doc) (m : Method) (s : St) :
    runStmts doc m s [] = .ok (.fine (s, .normal)) := runStmts.eq_1 ..

theorem tv_stmts_cons (doc : Doc) (m : Method) (s : St) (stmt : Stmt) (rest : List Stmt) :
    runStmts doc m s (stmt :: rest) = (do
      let out ← runStmt doc m s stmt
      match out with
      | .stuck => return .stuck
      | .fine (after, .normal) => runStmts doc m after rest
      | .fine other => return .fine other) := runStmts.eq_2 ..

/-- Export the lazy equation under a stable library name before quoting it in a tactic. -/
theorem tv_method (doc : Doc) (s : St) (m : Method) :
    runMethod doc s m = (do
      let out ← runStmts doc m s m.body
      match out with
      | .fine (after, .ret v) =>
        if returnOk doc after m v then return .fine (after.heap, after.statics, v)
        else return .stuck
      | _ => return .stuck) := runMethod.eq_def ..

set_option linter.defProp false in
/-- A stable alias for the lazy statement dispatch equation. Its inferred type
is the entire interpreter equation, rather than a second transcription of it. -/
def tv_stmt := @runStmt.eq_def

@[simp] theorem tv_accepts_I (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .I v = (match v with | .int _ => true | _ => false) := by cases v <;> rfl
@[simp] theorem tv_accepts_J (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .J v = (match v with | .long _ => true | _ => false) := by cases v <;> rfl
@[simp] theorem tv_accepts_Z (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .Z v = (match v with | .bool _ => true | _ => false) := by cases v <;> rfl
@[simp] theorem tv_accepts_B (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .B v = (match v with | .byte _ => true | _ => false) := by cases v <;> rfl
@[simp] theorem tv_accepts_S (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .S v = (match v with | .short _ => true | _ => false) := by cases v <;> rfl
@[simp] theorem tv_accepts_C (doc : Doc) (h : Heap) (v : Val) :
    accepts doc h .C v = (match v with | .char _ => true | _ => false) := by cases v <;> rfl

@[simp] theorem tv_int_not_null (v : JInt) : (Val.int v == .ref none) = false := rfl
@[simp] theorem tv_long_not_null (v : JLong) : (Val.long v == .ref none) = false := rfl
@[simp] theorem tv_bool_not_null (v : Bool) : (Val.bool v == .ref none) = false := rfl
@[simp] theorem tv_byte_not_null (v : JByte) : (Val.byte v == .ref none) = false := rfl
@[simp] theorem tv_short_not_null (v : JShort) : (Val.short v == .ref none) = false := rfl
@[simp] theorem tv_char_not_null (v : JChar) : (Val.char v == .ref none) = false := rfl

/-- The semantics' key membership and the emitter's ordered equality tests
use the same Boolean predicate (IR 3.3 switch; naming, Control flow). -/
@[simp] theorem tv_contains_key (key value : JInt) (keys : List JInt) :
    (key :: keys).contains value = (Java.icmpeq value key || keys.contains value) := by
  simp only [List.contains_cons, Java.icmpeq_def]

@[simp] theorem tv_icmpeq_true (a b : JInt) : Java.icmpeq a b = true ↔ a = b := by
  simp [Java.icmpeq_def]

/-- A successful scalar stage leaves the entire heap unchanged, hence both
read-slot preservation and entry value-class preservation, even in unrelated heaps. -/
theorem tv_keeps_heap (doc : Doc) (id : String) (e : Entry)
    (st : Statics) (v : Option Val) :
    keepsReads doc id e (.ok (.fine (e.heap, st, v))) := by
  constructor <;> intros <;> rfl

end Sem

namespace Sem.Tv
open Ir

/-- Continue a semantic step, retaining `stuck` and both non-return outcomes.
The continuation receives the complete state and completion, so a block can
handle its own break without swallowing a return or an outer break. -/
def after {R : Type} (run : JResult (Out (St × Compl)))
    (k : St → Compl → JResult (Out R)) : JResult (Out R) := do
  match ← run with
  | .stuck => return .stuck
  | .fine (s, c) => k s c

/-- The model text after a statement array is represented by `k`. -/
def exec {R : Type} (doc : Doc) (m : Method) (s : St) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) : JResult (Out R) :=
  after (runStmts doc m s body) k

def next {R : Type} (doc : Doc) (m : Method) (rest : List Stmt)
    (k : St → Compl → JResult (Out R)) (s : St) : Compl → JResult (Out R)
  | .normal => exec doc m s rest k
  | c => k s c

/-- The two equalities are deliberately oriented by the walk. For acyclic
code these strengthen the design's two implications: divergence is preserved
as well. No termination measure or argument-value enumeration is involved. -/
inductive Direction where
  | forward | backward

def Corresponds {R : Type} (direction : Direction) (sem model : JResult (Out R)) : Prop :=
  match direction with
  | .forward => sem = model
  | .backward => model = sem

@[simp] theorem after_ok {R : Type} (s : St) (c : Compl)
    (k : St → Compl → JResult (Out R)) :
    after (.ok (.fine (s, c))) k = k s c := rfl

@[simp] theorem after_stuck {R : Type} (k : St → Compl → JResult (Out R)) :
    after (.ok .stuck) k = .ok .stuck := rfl

@[simp] theorem after_throw {R : Type} (e : JExn)
    (k : St → Compl → JResult (Out R)) :
    after (.throw e) k = .throw e := rfl

@[simp] theorem after_div {R : Type} (k : St → Compl → JResult (Out R)) :
    after .div k = .div := rfl

theorem after_bind {A R : Type} (a : JResult A)
    (f : A → JResult (Out (St × Compl))) (k : St → Compl → JResult (Out R)) :
    after (a >>= f) k = (a >>= fun v => after (f v) k) := by
  cases a <;> rfl

theorem exec_nil {R : Type} (doc : Doc) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) : exec doc m s [] k = k s .normal := by
  rw [exec, tv_stmts_nil, after_ok]

theorem exec_cons {R : Type} (doc : Doc) (m : Method) (s : St)
    (stmt : Stmt) (rest : List Stmt) (k : St → Compl → JResult (Out R)) :
    exec doc m s (stmt :: rest) k = after (runStmt doc m s stmt) (next doc m rest k) := by
  rw [exec, tv_stmts_cons, after_bind]
  cases runStmt doc m s stmt with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

/-- IR 3.3 assign; naming's `let name := value`. The expression proof is
separate and local. In particular the statement lemma never opens a Java op. -/
theorem assign_eq (doc : Doc) (m : Method) (s : St) (name : String)
    (e : Ir.Expr) (narrow : Bool) (value : Val)
    (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, value)) :
    runStmt doc m s (.assign name e narrow) = .ok (.fine (s.bind name value, .normal)) := by
  rw [runStmt.eq_def, hn]
  simp only [he]

/-- IR 3.3 check.divisor; the exact emitted check, with the same width. -/
theorem check_int_eq (doc : Doc) (m : Method) (s : St) (e : Ir.Expr) (d : JInt)
    (he : evalE doc s e = some (.int d)) :
    runStmt doc m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt.eq_def]; simp only [callNode, he]

theorem check_long_eq (doc : Doc) (m : Method) (s : St) (e : Ir.Expr) (d : JLong)
    (he : evalE doc s e = some (.long d)) :
    runStmt doc m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt.eq_def]; simp only [callNode, he]

/-- IR 3.3 return, before the method boundary checks the return carrier. -/
theorem return_eq (doc : Doc) (m : Method) (s : St) (e : Ir.Expr) (v : Val)
    (he : evalE doc s e = some v) :
    runStmt doc m s (.ret (some e)) = .ok (.fine (s, .ret (some v))) := by
  rw [runStmt.eq_def]; simp only [callNode, he]

theorem return_void_eq (doc : Doc) (m : Method) (s : St) :
    runStmt doc m s (.ret none) = .ok (.fine (s, .ret none)) := by
  rw [runStmt.eq_def]; rfl

theorem throw_eq (doc : Doc) (m : Method) (s : St) (cls : String) (exn : JExn)
    (he : exnOf doc cls = some exn) : runStmt doc m s (.throw cls) = .throw exn := by
  rw [runStmt.eq_def]; simp only [callNode, he]

/-- IR 3.3 if; the two arm obligations are independent, so walking an arm
never re-normalizes the other arm or the method prefix. -/
theorem if_eq (doc : Doc) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (hc : evalC doc s c = some b) :
    runStmt doc m s (.ite c yes no) =
      if b then runStmts doc m s yes else runStmts doc m s no := by
  rw [runStmt.eq_def]; simp only [callNode, hc]
  cases b <;> rfl

/-- A switch selects its first matching arm; selection is proved separately
from execution so no case body is unfolded while testing the keys. -/
theorem switch_eq (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body) :
    runStmt doc m s (.switch e cs default) = runStmts doc m s body := by
  rw [runStmt.eq_def]; simp only [callNode, he, hc]

/-- IR 3.3 block and break; only this block's label becomes fall-through. -/
def blockNext {R : Type} (id : Nat) (k : St → Compl → JResult (Out R))
    (s : St) : Compl → JResult (Out R)
  | .brk target => k s (if target == id then .normal else .brk target)
  | c => k s c

theorem block_eq {R : Type} (doc : Doc) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) :
    after (runStmt doc m s (.block id body)) k = exec doc m s body (blockNext id k) := by
  rw [runStmt.eq_def]
  simp only [callNode, after_bind, exec]
  cases runStmts doc m s body with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

theorem break_eq (doc : Doc) (m : Method) (s : St) (target : Nat) :
    runStmt doc m s (.brk target) = .ok (.fine (s, .brk target)) := by
  rw [runStmt.eq_def]; rfl

/-- Scalar name lookup is the only way a local expression reads the current
state. The finite `names` map is made from the model's actual let bindings. -/
theorem load_local (doc : Doc) (s : St) (names : Locals) (name : String) (v : Val)
    (hs : Sim doc s names) (hn : lookup names name = some v) :
    evalE doc s (.load (.local name)) = some v := hs name v hn

theorem expr_unop (doc : Doc) (s : St) (op : String) (e : Ir.Expr) (a v : Val)
    (he : evalE doc s e = some a) (hop : evalUnop op a = some v) :
    evalE doc s (.unop op e) = some v := by
  simp only [evalE, he]; exact hop

theorem expr_binop (doc : Doc) (s : St) (op : String) (l r : Ir.Expr) (a b v : Val)
    (hl : evalE doc s l = some a) (hr : evalE doc s r = some b)
    (hop : evalBinop op a b = some v) :
    evalE doc s (.binop op l r) = some v := by
  simp only [evalE, hl, hr]; exact hop

theorem expr_conv (doc : Doc) (s : St) (op : String) (e : Ir.Expr) (a v : Val)
    (he : evalE doc s e = some a) (hop : evalConv op a = some v) :
    evalE doc s (.conv op e) = some v := by
  simp only [evalE, he]; exact hop

theorem expr_cmp (doc : Doc) (s : St) (op : String) (l r : Ir.Expr) (a b : JInt) (v : Bool)
    (hl : evalE doc s l = some (.int a)) (hr : evalE doc s r = some (.int b))
    (hop : evalCmp op a b = some v) :
    evalC doc s (.cmp op l r) = some v := by
  simp only [evalC, hl, hr]; exact hop

/-- A successful model division supplies the pure IR expression's value;
its throwing alternative is handled at the explicit divisor-check statement. -/
theorem expr_idiv (a b q : JInt) (h : Java.idiv a b = .ok q) :
    evalBinop "idiv" (.int a) (.int b) = some (.int q) := by
  simp only [evalBinop, h, pureValue, Option.map_some]
theorem expr_irem (a b q : JInt) (h : Java.irem a b = .ok q) :
    evalBinop "irem" (.int a) (.int b) = some (.int q) := by
  simp only [evalBinop, h, pureValue, Option.map_some]
theorem expr_ldiv (a b q : JLong) (h : Java.ldiv a b = .ok q) :
    evalBinop "ldiv" (.long a) (.long b) = some (.long q) := by
  simp only [evalBinop, h, pureValue, Option.map_some]
theorem expr_lrem (a b q : JLong) (h : Java.lrem a b = .ok q) :
    evalBinop "lrem" (.long a) (.long b) = some (.long q) := by
  simp only [evalBinop, h, pureValue, Option.map_some]

/-- The operation equations are used only at the join between the pure IR
operator and the emitted monadic operator, never to normalize a whole method. -/
theorem idiv_checked (a b : JInt) (h : Java.checkDivisor b = .ok ()) :
    ∃ q, Java.idiv a b = .ok q := by
  simp only [Java.checkDivisor_def] at h
  split at h <;> simp_all [Java.idiv_def]
theorem irem_checked (a b : JInt) (h : Java.checkDivisor b = .ok ()) :
    ∃ q, Java.irem a b = .ok q := by
  simp only [Java.checkDivisor_def] at h
  split at h <;> simp_all [Java.irem_def]
theorem ldiv_checked (a b : JLong) (h : Java.checkDivisor b = .ok ()) :
    ∃ q, Java.ldiv a b = .ok q := by
  simp only [Java.checkDivisor_def] at h
  split at h <;> simp_all [Java.ldiv_def]
theorem lrem_checked (a b : JLong) (h : Java.checkDivisor b = .ok ()) :
    ∃ q, Java.lrem a b = .ok q := by
  simp only [Java.checkDivisor_def] at h
  split at h <;> simp_all [Java.lrem_def]

/-- Assignment, forward: retain the new binding in `Sim` for the continuation. -/
theorem assign_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (names : Locals) (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hs : Sim doc s names) (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, v))
    (hk : Sim doc (s.bind name v) ((name, v) :: names) →
      Corresponds .forward (k (s.bind name v) .normal) model) :
    Corresponds .forward (after (runStmt doc m s (.assign name e narrow)) k)
      model := by
  rw [assign_eq doc m s name e narrow v hn he, after_ok]
  exact hk (sim_assign doc s names hs name v)

theorem check_int_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JInt) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.int v))
    (hk : Java.checkDivisor v = .ok () → Corresponds .forward (k s .normal) (model ())) :
    Corresponds .forward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_int_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => rfl
  | throw exn => rfl
  | ok u => cases u; exact hk hc

theorem check_long_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JLong) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.long v))
    (hk : Java.checkDivisor v = .ok () → Corresponds .forward (k s .normal) (model ())) :
    Corresponds .forward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_long_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => rfl
  | throw exn => rfl
  | ok u => cases u; exact hk hc

theorem return_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : Val) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v)
    (hk : Corresponds .forward (k s (.ret (some v))) model) :
    Corresponds .forward (after (runStmt doc m s (.ret (some e))) k) model := by
  rw [return_eq doc m s e v he, after_ok]; exact hk

theorem return_void_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .forward (k s (.ret none)) model) :
    Corresponds .forward (after (runStmt doc m s (.ret none)) k) model := by
  rw [return_void_eq, after_ok]; exact hk

theorem throw_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (cls : String) (exn : JExn) (k : St → Compl → JResult (Out R))
    (he : exnOf doc cls = some exn) :
    Corresponds .forward (after (runStmt doc m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc m s cls exn he, after_throw]; rfl

theorem if_forward {R : Type} (doc : Doc) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (k : St → Compl → JResult (Out R))
    (modelYes modelNo : JResult (Out R)) (hc : evalC doc s c = some b)
    (hy : b = true → Corresponds .forward (exec doc m s yes k) modelYes)
    (hn : b = false → Corresponds .forward (exec doc m s no k) modelNo) :
    Corresponds .forward (after (runStmt doc m s (.ite c yes no)) k)
      (if b then modelYes else modelNo) := by
  rw [if_eq doc m s c yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem switch_forward {R : Type} (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body)
    (hk : Corresponds .forward (exec doc m s body k) model) :
    Corresponds .forward (after (runStmt doc m s (.switch e cs default)) k) model := by
  rw [switch_eq doc m s e cs default body v he hc]; exact hk

theorem block_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .forward (exec doc m s body (blockNext id k)) model) :
    Corresponds .forward (after (runStmt doc m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_forward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .forward (k s (.brk target)) model) :
    Corresponds .forward (after (runStmt doc m s (.brk target)) k) model := by
  rw [break_eq, after_ok]; exact hk

/-- Assignment, backward: retain the new binding in `Sim` for the continuation. -/
theorem assign_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (names : Locals) (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hs : Sim doc s names) (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, v))
    (hk : Sim doc (s.bind name v) ((name, v) :: names) →
      Corresponds .backward (k (s.bind name v) .normal) model) :
    Corresponds .backward (after (runStmt doc m s (.assign name e narrow)) k)
      model := by
  rw [assign_eq doc m s name e narrow v hn he, after_ok]
  exact hk (sim_assign doc s names hs name v)

theorem check_int_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JInt) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.int v))
    (hk : Java.checkDivisor v = .ok () → Corresponds .backward (k s .normal) (model ())) :
    Corresponds .backward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_int_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => rfl
  | throw exn => rfl
  | ok u => cases u; exact hk hc

theorem check_long_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JLong) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.long v))
    (hk : Java.checkDivisor v = .ok () → Corresponds .backward (k s .normal) (model ())) :
    Corresponds .backward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_long_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => rfl
  | throw exn => rfl
  | ok u => cases u; exact hk hc

theorem return_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : Val) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v)
    (hk : Corresponds .backward (k s (.ret (some v))) model) :
    Corresponds .backward (after (runStmt doc m s (.ret (some e))) k) model := by
  rw [return_eq doc m s e v he, after_ok]; exact hk

theorem return_void_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .backward (k s (.ret none)) model) :
    Corresponds .backward (after (runStmt doc m s (.ret none)) k) model := by
  rw [return_void_eq, after_ok]; exact hk

theorem throw_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (cls : String) (exn : JExn) (k : St → Compl → JResult (Out R))
    (he : exnOf doc cls = some exn) :
    Corresponds .backward (after (runStmt doc m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc m s cls exn he, after_throw]; rfl

theorem if_backward {R : Type} (doc : Doc) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (k : St → Compl → JResult (Out R))
    (modelYes modelNo : JResult (Out R)) (hc : evalC doc s c = some b)
    (hy : b = true → Corresponds .backward (exec doc m s yes k) modelYes)
    (hn : b = false → Corresponds .backward (exec doc m s no k) modelNo) :
    Corresponds .backward (after (runStmt doc m s (.ite c yes no)) k)
      (if b then modelYes else modelNo) := by
  rw [if_eq doc m s c yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem switch_backward {R : Type} (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body)
    (hk : Corresponds .backward (exec doc m s body k) model) :
    Corresponds .backward (after (runStmt doc m s (.switch e cs default)) k) model := by
  rw [switch_eq doc m s e cs default body v he hc]; exact hk

theorem block_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .backward (exec doc m s body (blockNext id k)) model) :
    Corresponds .backward (after (runStmt doc m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_backward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .backward (k s (.brk target)) model) :
    Corresponds .backward (after (runStmt doc m s (.brk target)) k) model := by
  rw [break_eq, after_ok]; exact hk

/-- The emitter joins tests with ` || `, which Lean parses to the left. -/
def keyTestFrom (v : JInt) (acc : Bool) : List JInt → Bool
  | [] => acc
  | k :: ks => keyTestFrom v (acc || Java.icmpeq v k) ks

def keyTest (v : JInt) : List JInt → Bool
  | [] => false
  | k :: ks => keyTestFrom v (Java.icmpeq v k) ks

theorem keyTestFrom_eq (v : JInt) (acc : Bool) (ks : List JInt) :
    keyTestFrom v acc ks = (acc || ks.contains v) := by
  induction ks generalizing acc with
  | nil => simp [keyTestFrom]
  | cons k ks ih => rw [keyTestFrom, ih, tv_contains_key, Bool.or_assoc]

theorem contains_keyTest (v : JInt) (ks : List JInt) : ks.contains v = keyTest v ks := by
  cases ks with
  | nil => rfl
  | cons k ks => rw [keyTest, keyTestFrom_eq, tv_contains_key]

def caseKeys (keys : List String) : Option (List JInt) :=
  keys.mapM fun k => (literal k (-2147483648) 2147483647).map (BitVec.ofInt 32)

def casesExec {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (cs : List (List String × List Stmt)) (default : List Stmt)
    (k : St → Compl → JResult (Out R)) : JResult (Out R) :=
  match selectCase v default cs with
  | none => .ok .stuck
  | some body => exec doc m s body k

theorem switch_start {R : Type} (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (he : evalE doc s e = some (.int v)) :
    after (runStmt doc m s (.switch e cs default)) k = casesExec doc m s v cs default k := by
  rw [runStmt.eq_def]
  simp only [callNode, he, casesExec]
  cases selectCase v default cs <;> rfl

theorem cases_nil {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (default : List Stmt) (k : St → Compl → JResult (Out R)) :
    casesExec doc m s v [] default k = exec doc m s default k := rfl

theorem cases_cons {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (hk : caseKeys keys = some ks) :
    casesExec doc m s v ((keys,body)::cs) default k =
      if keyTest v ks then exec doc m s body k else casesExec doc m s v cs default k := by
  unfold casesExec
  simp only [selectCase, caseKeys] at hk ⊢
  rw [hk]
  change (match (if ks.contains v then some body else selectCase v default cs) with
    | none => JResult.ok Out.stuck | some b => exec doc m s b k) = _
  rw [contains_keyTest]
  cases keyTest v ks <;> rfl

/-- One ordered switch test, forward; the case body and remaining tests
are separate proof obligations, just as the emitted `if` chain is. -/
theorem cases_forward {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (yes no : JResult (Out R)) (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Corresponds .forward (exec doc m s body k) yes)
    (hn : keyTest v ks = false → Corresponds .forward (casesExec doc m s v cs default k) no) :
    Corresponds .forward (casesExec doc m s v ((keys,body)::cs) default k)
      (if keyTest v ks then yes else no) := by
  rw [cases_cons doc m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

/-- One ordered switch test, backward; the case body and remaining tests
are separate proof obligations, just as the emitted `if` chain is. -/
theorem cases_backward {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (yes no : JResult (Out R)) (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Corresponds .backward (exec doc m s body k) yes)
    (hn : keyTest v ks = false → Corresponds .backward (casesExec doc m s v cs default k) no) :
    Corresponds .backward (casesExec doc m s v ((keys,body)::cs) default k)
      (if keyTest v ks then yes else no) := by
  rw [cases_cons doc m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

end Sem.Tv
