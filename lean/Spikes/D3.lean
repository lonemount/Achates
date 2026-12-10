import Lean
import Std.Tactic.BVDecide

/-!
# D3 spike (M0-T6): `jstep`, a stepping tactic for `JResult` models

Question (PLAN §4, D3; §16 questions 1 and 2): can Achates have its own `jstep`/`jstep*`, modeled
on the idea of Aeneas's `step`, that proves a spec of a monadic model by stepping through its
binds with registered spec lemmas, with `bv_decide` or `simp` for the arithmetic left over?

Self-contained: imports Lean core and `Std.Tactic.BVDecide` only, and no other spike.  Run with
`cd lean && lake env lean Spikes/D3.lean` (about 4 s; it prints only the `#print axioms` lines).
Everything else is a theorem, an `example` or a `#guard`, so a wrong claim fails the file.
`docs/decisions.md` (D3) has the decision and the evidence, `docs/notes/jstep.md` what was
learned about the toolchain.

Contents, in file order:
1. `JExn`, `JResult` and its `Lean.Order` instances, as D2 decided them (`partial_fixpoint`;
   `LawfulMonad` and the admissibility lemmas of D2 are not needed here and are left out).
2. `Spec x P Q`: a total-correctness triple with two exits, and the rules of stepping.
3. The tactic: registry, matching of spec lemmas, discharge of their hypotheses, `jstep`, `jstep*`.
4. The Java operations of D1 that the models use, and `laload`/`lastore` as in D2.
5. Spec lemmas for the operations that can throw.
6. Model 1: a straight-line method with a step that can throw (`idiv`), and three specs of it.
7. Model 2: PLAN §6.3's loop in D2's form, its spec (total correctness, by induction on a measure
   through the generated equation), and the method around it.
8. Checks: the specs are not vacuous (also for a loop that never ends), the tactic reports what it
   cannot do, the models and the copied operations agree with the JDK on edge values.
9. A spec without preconditions for `idiv`, and the exact behavior of model 1 from it.
-/

set_option linter.unusedSimpArgs false

universe u

namespace D3

open Lean.Order

/-! ## 1. `JResult` (D2's form) -/

structure JExn where
  cls : String
  supers : List String
  deriving Repr, DecidableEq

def JExn.aioobe : JExn :=
  ⟨"java.lang.ArrayIndexOutOfBoundsException",
    ["java.lang.IndexOutOfBoundsException", "java.lang.RuntimeException",
     "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]⟩

def JExn.arith : JExn :=
  ⟨"java.lang.ArithmeticException",
    ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable",
     "java.lang.Object"]⟩

inductive JResult (α : Type u) : Type u where
  | ok (a : α)
  | throw (e : JExn)
  | div
  deriving Repr, DecidableEq

namespace JResult

variable {α : Type u}

instance : Monad JResult where
  pure := ok
  bind x f := match x with
    | ok a => f a
    | throw e => throw e
    | div => div

instance : PartialOrder (JResult α) :=
  inferInstanceAs (PartialOrder (FlatOrder (JResult.div : JResult α)))

instance : CCPO (JResult α) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.div : JResult α)))

instance : MonoBind JResult where
  bind_mono_left h := by
    cases h
    · exact FlatOrder.rel.bot
    · exact FlatOrder.rel.refl
  bind_mono_right h := by
    cases ‹JResult _›
    · exact h _
    · exact FlatOrder.rel.refl
    · exact FlatOrder.rel.refl

end JResult

/-! ## 2. Specifications -/

/-- `Spec x P Q`: `x` terminates, and either returns a value satisfying `P` or throws an
exception satisfying `Q`. -/
def Spec {α : Type u} (x : JResult α) (P : α → Prop) (Q : JExn → Prop := fun _ => False) : Prop :=
  match x with
  | .ok a => P a
  | .throw e => Q e
  | .div => False

namespace Spec

variable {α β : Type u} {x : JResult α} {P : α → Prop} {Q : JExn → Prop}

/-- Bind: a spec of the first step, and a spec of the rest for every result it allows.  The
exceptions the first step allows must be ones the whole computation allows. -/
theorem bind {f : α → JResult β} {P' : α → Prop} {Q' : JExn → Prop} {R : β → Prop}
    (hx : Spec x P' Q') (hf : ∀ a, P' a → Spec (f a) R Q) (hq : ∀ e, Q' e → Q e) :
    Spec (x >>= f) R Q := by
  cases x with
  | ok a => exact hf a hx
  | throw e => exact hq e hx
  | div => exact hx.elim

/-- Consequence: the last step of a computation, or any step, with a weaker conclusion. -/
theorem mono {P' : α → Prop} {Q' : JExn → Prop}
    (hx : Spec x P' Q') (hp : ∀ a, P' a → P a) (hq : ∀ e, Q' e → Q e) : Spec x P Q := by
  cases x with
  | ok a => exact hp a hx
  | throw e => exact hq e hx
  | div => exact hx.elim

/-- The end of a computation: the result satisfies the postcondition. -/
theorem pure (a : α) (h : P a) : Spec (Pure.pure a : JResult α) P Q := h

/-- The end of a computation by `throw`: the exception satisfies the exception clause. -/
theorem throw' (e : JExn) (h : Q e) : Spec (JResult.throw e : JResult α) P Q := h

theorem ite {c : Prop} [Decidable c] {t e : JResult α}
    (ht : c → Spec t P Q) (he : ¬c → Spec e P Q) : Spec (if c then t else e) P Q := by
  by_cases h : c
  · simp only [h, ↓reduceIte]; exact ht h
  · simp only [h, ↓reduceIte]; exact he h

theorem dite {c : Prop} [Decidable c] {t : c → JResult α} {e : ¬c → JResult α}
    (ht : ∀ h, Spec (t h) P Q) (he : ∀ h, Spec (e h) P Q) : Spec (if h : c then t h else e h) P Q := by
  by_cases h : c
  · simp only [h, ↓reduceDIte]; exact ht h
  · simp only [h, ↓reduceDIte]; exact he h

end Spec

/-! ## 3. The tactic

`jstep` looks at the goal `Spec x P Q` and at the head of `x`, after unfolding beta redexes and
matchers on constructors:

* `let v := e; b`: keep `v` as a local definition and go on with `b`;
* `if c then t else e` (and `dite`): two goals, with `h : c` and `hn : ¬c`;
* `pure a`, `.ok a`: the goal becomes `P a`; `.throw e`: it becomes `Q e`;
* `bind m f`, or a call `m` in tail position: find a spec lemma `∀ …, hyps → Spec m P' Q'` (an
  extra term, a hypothesis, or the registry), unify it with `m`, try to discharge `hyps`, and
  continue with `∀ a, P' a → Spec (f a) P Q`, introducing `a` (named after the Java local) and
  the postcondition `h_a`, split into its `∧`/`∃` components.

What it cannot do it leaves: hypotheses of a spec lemma that the discharger fails on become goals
(after the postcondition goals), a call without a spec is an error for `jstep` and a stuck goal
for `jstep*`. -/

section JStepTactic

open Lean Meta Elab Tactic

namespace JStep

/-- `Spec α x P Q` taken apart: the function and the four arguments. -/
structure Parts where
  fn : Expr
  args : Array Expr

def Parts.x (p : Parts) : Expr := p.args[1]!

def parseSpec? (t : Expr) : Option Parts :=
  let t := t.consumeMData
  if t.isAppOfArity ``Spec 4 then some ⟨t.getAppFn, t.getAppArgs⟩ else none

/-- Head normal form of a monadic term: metavariables, beta, matchers on constructors. -/
partial def headNorm (e : Expr) : MetaM Expr := do
  let e ← instantiateMVars e
  let e := e.consumeMData
  if e.isHeadBetaTarget then return ← headNorm e.headBeta
  match ← reduceMatcher? e with
  | .reduced e' => headNorm e'
  | _ => return e


/-! ### The registry

An attribute cannot be used in the file that declares it (its extension is created by an
`initialize`, which only runs when the file is imported; `Unknown attribute` otherwise), so this
spike has no `@[jspec]`.  Its stand-in is a scan of the theorems declared in this file whose
conclusion is a `Spec`, tried in name order.  `docs/notes/jstep.md` gives the attribute and its
environment extension, checked in a scratch package: they change only this section. -/

/-- Is `t`, under its leading binders, a `Spec`? -/
def isSpecType (t : Expr) : Bool := t.getForallBody.isAppOfArity ``Spec 4

/-- The declared specs that may speak about the call `m`.  Here: the theorems of this file that
state a `Spec`, except the rules of `D3.Spec`, whatever `m` is.  An attribute database would
return the entries whose key matches `m`. -/
def declaredSpecs (_m : Expr) : MetaM (Array Name) := do
  let env ← getEnv
  let mut acc : Array Name := #[]
  for (n, ci) in env.constants.map₂.toList do
    if ci.isTheorem && !n.isInternal && !(`D3.Spec).isPrefixOf n && isSpecType ci.type then
      acc := acc.push n
  return acc.qsort Name.lt

/-- Proofs that may prove a `Spec` of the call `m`: the terms given to the tactic, the local
hypotheses (latest first), then the declared specs. -/
def candidates (extra : Array Expr) (m : Expr) : MetaM (Array Expr) := do
  let mut acc := extra
  for d in (← getLCtx).decls.toList.reverse do
    if let some d := d then
      if !d.isImplementationDetail && isSpecType (← instantiateMVars d.type) then
        acc := acc.push d.toExpr
  for n in ← declaredSpecs m do
    acc := acc.push (← mkConstWithFreshMVarLevels n)
  return acc

/-- A spec proof for a call, the hypotheses of the spec (`pre`), and the ones of them that the
discharger left open (`open_`). -/
structure Found where
  proof : Expr
  pre : Array MVarId
  open_ : List MVarId := []

/-- Instantiate the candidate `pf` so that it speaks about the call `m`.  The hypotheses of the
lemma that unification did not fix become `pre`; anything else left open is a failure. -/
def tryCandidate (pf : Expr) (m : Expr) : MetaM (Option Found) := do
  let s ← saveState
  try
    let (xs, bis, concl) ← forallMetaTelescopeReducing (← instantiateMVars (← inferType pf))
    let some p := parseSpec? concl | s.restore; return none
    unless (← withReducible <| isDefEq p.x m) do s.restore; return none
    let mut pre := #[]
    for x in xs, bi in bis do
      let mv := x.mvarId!
      if ← mv.isAssigned then continue
      if bi.isInstImplicit then
        mv.assign (← synthInstance (← mv.getType))
      else if ← isProp (← mv.getType) then
        pre := pre.push mv
      else
        s.restore; return none
    return some { proof := mkAppN pf xs, pre }
  catch _ =>
    s.restore; return none

/-- What the tactics are given: extra spec proofs, and the tactic that discharges the hypotheses
of a spec lemma (default: `assumption`, `omega`, `simp`). -/
structure Cfg where
  extra : Array Expr := #[]
  disch : TacticM Unit := do evalTactic (← `(tactic| first | assumption | omega | (simp <;> fail)))

/-- The goals a step leaves: the continuation (and both branches of an `if`) in `main`, the
hypotheses of the spec lemma it used that could not be discharged in `side`. -/
structure Out where
  main : List MVarId
  side : List MVarId := []

/-- Run `tac` on `g`; the goals it leaves (or `g` itself, unchanged, if `tac` fails). -/
def runOn (g : MVarId) (tac : TacticM Unit) : TacticM (List MVarId) := do
  if ← g.isAssigned then return []
  let saved ← getGoals
  let s ← Tactic.saveState
  setGoals [g]
  try
    Tactic.withoutRecover tac
    let rest ← getUnsolvedGoals
    setGoals saved
    return rest
  catch _ =>
    s.restore
    setGoals saved
    return [g]

/-- The first candidate whose hypotheses are all discharged; failing that, the first that
matches, with the goals its discharger left open. -/
def findSpec (cfg : Cfg) (m : Expr) : TacticM (Option Found) := do
  let mut fallback : Option Found := none
  for pf in ← candidates cfg.extra m do
    let s ← saveState
    match ← tryCandidate pf m with
    | none => pure ()
    | some f =>
      let mut left := []
      for h in f.pre do
        left := left ++ (← runOn h cfg.disch)
      if left.isEmpty then return some { f with open_ := [] }
      if fallback.isNone then fallback := some { f with open_ := left } else s.restore
  return fallback

/-- Apply the theorem `rule` to `g`: unify its conclusion with the goal, and return the
metavariables of its explicit arguments that unification left open (its hypotheses), in order. -/
def applyRule (g : MVarId) (rule : Name) : MetaM (Array MVarId) := do
  let c ← mkConstWithFreshMVarLevels rule
  let (xs, bis, concl) ← forallMetaTelescopeReducing (← inferType c)
  unless ← isDefEq concl (← g.getType) do
    throwError "jstep: rule {rule} does not apply to {← g.getType}"
  g.assign (mkAppN c xs)
  let mut hyps := #[]
  for x in xs, bi in bis do
    if bi.isExplicit && !(← x.mvarId!.isAssigned) then hyps := hyps.push x.mvarId!
  return hyps

/-- `h_q₁`, `h_q₂`, … -/
def subName (base : Name) (i : Nat) : Name :=
  let digits := (toString i).toList.map fun c => "₀₁₂₃₄₅₆₇₈₉".toList[c.toNat - '0'.toNat]!
  Name.mkSimple (base.toString ++ String.ofList digits)

/-- Split a hypothesis stated as `∧` or `∃` into its components, named after `base`. -/
partial def destruct (g : MVarId) (h : FVarId) (base : Name) (idx : Nat := 1) : MetaM MVarId :=
    g.withContext do
  let ty ← whnfR (← instantiateMVars (← h.getType))
  if ty.isAppOfArity ``And 2 then
    let sub ← g.cases h #[⟨true, [subName base idx, subName base (idx + 1)]⟩]
    let some s := sub[0]? | return g
    let some l := s.fields[0]? | return g
    let some r := s.fields[1]? | return g
    let g ← destruct s.mvarId l.fvarId! (subName base idx)
    destruct g r.fvarId! base (idx + 1)
  else if ty.isAppOfArity ``Exists 2 then
    let w := match ty.appArg!.consumeMData with | .lam n .. => n | _ => `w
    let sub ← g.cases h #[⟨true, [w, subName base idx]⟩]
    let some s := sub[0]? | return g
    let some r := s.fields[1]? | return g
    destruct s.mvarId r.fvarId! base idx
  else
    return g

def hypName (n : Name) : Name := Name.mkSimple s!"h_{n.eraseMacroScopes}"

/-- Introduce the result `a` of a step and the fact `h` that the postcondition gives about it. -/
def introResult (g : MVarId) (n : Name) : MetaM MVarId := do
  let (_, g) ← g.intro n
  let (h, g) ← g.intro (hypName n)
  let g ← g.replaceLocalDeclDefEq h (← instantiateMVars (← g.withContext h.getType)).headBeta
  destruct g h (hypName n)

/-- Close `g` if some hypothesis is `False` (a postcondition that no result satisfies). -/
def closeIfFalse (g : MVarId) : MetaM Bool := g.withContext do
  for d in (← getLCtx) do
    if !d.isImplementationDetail && (← instantiateMVars d.type).isConstOf ``False then
      g.assign (← mkFalseElim (← g.getType) d.toExpr)
      return true
  return false

/-- The name a Java local gets: the binder of the continuation, unless the `do` notation made it
up (`__x✝` for a destructured tuple). -/
def binderName (f : Expr) : Name :=
  match f.consumeMData with
  | .lam n .. => if n.hasMacroScopes || n.toString.startsWith "__" then `r else n
  | _ => `r

/-- Close an exception clause `∀ e, Q' e → Q e` when it is trivial; otherwise leave it. -/
def dischargeExc (g : MVarId) : TacticM (List MVarId) := do
  let (_, g) ← g.intro `e
  let (h, g) ← g.intro `h
  let g ← g.replaceLocalDeclDefEq h (← instantiateMVars (← g.withContext h.getType)).headBeta
  runOn g (do
    evalTactic (← `(tactic| first | (exfalso; assumption) | assumption | simp_all)))

/-- One step at the head of `Spec x P Q`.  Fails with a reason if there is none. -/
def step (cfg : Cfg) (g : MVarId) : TacticM Out := g.withContext do
  let t ← instantiateMVars (← g.getType)
  let some p := parseSpec? t | throwError "jstep: the goal is not a Spec: {t}"
  let x ← headNorm p.x
  -- a total `let`: keep it as a local definition
  if let .letE n ty v b nd := x then
    let g ← g.change (.letE n ty v (mkAppN p.fn (p.args.set! 1 b)) nd)
    let (_, g) ← g.intro n
    return { main := [g] }
  -- `if c then t else e`
  if x.isAppOfArity ``ite 5 then
    let hs ← applyRule g ``Spec.ite
    let (_, g1) ← hs[0]!.intro `h
    let (_, g2) ← hs[1]!.intro `hn
    return { main := [g1, g2] }
  if x.isAppOfArity ``dite 5 then
    let hs ← applyRule g ``Spec.dite
    let (_, g1) ← hs[0]!.intro `h
    let (_, g2) ← hs[1]!.intro `hn
    return { main := [g1, g2] }
  -- the end of the computation
  if x.isAppOfArity ``Pure.pure 4 || x.isAppOfArity ``JResult.ok 2 then
    let hs ← applyRule g ``Spec.pure
    let g' ← hs[0]!.change (← instantiateMVars (← hs[0]!.getType)).headBeta
    return { main := [g'] }
  if x.isAppOfArity ``JResult.throw 2 then
    let hs ← applyRule g ``Spec.throw'
    return { main := [hs[0]!] }
  -- a bind whose first computation has a spec, or a call in tail position
  let isBind := x.isAppOfArity ``Bind.bind 6
  let call := if isBind then x.getArg! 4 else x
  let some found ← findSpec cfg (← headNorm call)
    | throwError "jstep: no spec for {call}"
  let hs ← applyRule g (if isBind then ``Spec.bind else ``Spec.mono)
  let hx := hs[0]!
  unless ← isDefEq (← hx.getType) (← inferType found.proof) do
    throwError "jstep: internal: spec {found.proof} does not fit {← hx.getType}"
  hx.assign found.proof
  let side := found.open_ ++ (← dischargeExc hs[2]!)
  let name := if isBind then binderName (x.getArg! 5) else `r
  let g' ← introResult hs[1]! name
  return { main := [g'], side }

/-- `jstep*`: step every goal until none has a step left.  The goals that remain are returned
in this order: the stuck ones (postconditions, calls without a spec) in program order, then the
hypotheses of specs that could not be discharged, in program order. -/
partial def stepStar (cfg : Cfg) (g : MVarId) : TacticM (List MVarId) := do
  let rec go (todo : List MVarId) (done sides : Array MVarId) (fuel : Nat) :
      TacticM (Array MVarId × Array MVarId) := do
    match todo, fuel with
    | [], _ => return (done, sides)
    | g :: rest, 0 => return (done ++ (g :: rest).toArray, sides)
    | g :: rest, fuel + 1 =>
      let s ← Tactic.saveState
      match ← (try some <$> step cfg g catch _ => s.restore; pure none) with
      | some o =>
        let mut open_ := []
        for g' in o.main do
          if !(← closeIfFalse g') then open_ := open_ ++ [g']
        go (open_ ++ rest) done (sides ++ o.side.toArray) fuel
      | none => go rest (done.push g) sides fuel
  let (done, sides) ← go [g] #[] #[] 10000
  return (done ++ sides).toList

end JStep

/-- `jstep` and `jstep*`, with extra spec proofs in brackets and a discharger for the hypotheses
of the specs used.  The star is a separate token: in the `tactic` category the first atom of a
syntax is an identifier-like keyword, so `"jstep*"` as one atom never matches. -/
syntax (name := jstepTac) "jstep" (" [" term,* "]")? (" (" &"disch" " := " tacticSeq ")")? : tactic
syntax (name := jstepStarTac) "jstep" noWs "*" (" [" term,* "]")? (" (" &"disch" " := " tacticSeq ")")? : tactic

private def elabCfg (ts disch : Syntax) : TacticM JStep.Cfg := do
  let extra ← if ts.isNone then pure #[] else ts[1].getSepArgs.mapM fun t => Tactic.elabTerm t none
  if disch.isNone then return { extra }
  else return { extra, disch := evalTactic disch[3] }

@[tactic jstepTac] def evalJStep : Tactic := fun stx => withMainContext do
  let cfg ← elabCfg stx[1] stx[2]
  let g ← getMainGoal
  let o ← JStep.step cfg g
  replaceMainGoal (o.main ++ o.side)

@[tactic jstepStarTac] def evalJStepStar : Tactic := fun stx => withMainContext do
  let cfg ← elabCfg stx[2] stx[3]
  let g ← getMainGoal
  replaceMainGoal (← JStep.stepStar cfg g)

end JStepTactic

/-! ## 4. Java operations (D1's definitions) -/

abbrev JInt := BitVec 32
abbrev JLong := BitVec 64

namespace Java

def iadd (a b : JInt) : JInt := a + b
def ladd (a b : JLong) : JLong := a + b
def land (a b : JLong) : JLong := a &&& b
def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32)
def ishr (a s : JInt) : JInt := a.sshiftRight' (s &&& 31#32)
def lshr (a : JLong) (s : JInt) : JLong := a.sshiftRight' (s &&& 63#32)
/-- `if_icmplt`: signed. -/
def icmplt (a b : JInt) : Bool := a.slt b

/-- `idiv`: a zero divisor throws; `BitVec.sdiv` is Java's `/` otherwise, `MIN / -1 = MIN` included. -/
def idiv (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw .arith else .ok (a.sdiv b)

/-- `laload` on an array modeled as a list (D2's stand-in; D4 fixes the real `JArray`). -/
def laload (a : List JLong) (i : JInt) : JResult JLong :=
  if i.toInt < 0 then .throw .aioobe else
  match a[i.toNat]? with
  | some x => .ok x
  | none => .throw .aioobe

def lastore (a : List JLong) (i : JInt) (v : JLong) : JResult (List JLong) :=
  if i.toInt < 0 ∨ a.length ≤ i.toNat then .throw .aioobe else .ok (a.set i.toNat v)

end Java

/-! ## 5. Spec lemmas for the operations

The fallible operations are the ones that need one; total operations appear as `let`. -/

namespace Java

theorem idiv_spec (a b : JInt) (h : b ≠ 0#32) : Spec (idiv a b) (fun r => r = a.sdiv b) := by
  simp [idiv, h, Spec]

theorem idiv_zero_spec (a : JInt) : Spec (idiv a 0#32) (fun _ => False) (fun e => e = JExn.arith) := by
  simp [idiv, Spec]

theorem laload_spec (a : List JLong) (i : JInt) (h0 : 0 ≤ i.toInt) (h : i.toNat < a.length) :
    Spec (laload a i) (fun v => a[i.toNat]? = some v) := by
  have h1 : ¬ i.toInt < 0 := by omega
  simp [laload, h1, h, Spec]

theorem lastore_spec (a : List JLong) (i : JInt) (v : JLong) (h0 : 0 ≤ i.toInt)
    (h : i.toNat < a.length) :
    Spec (lastore a i v) (fun a' => a' = a.set i.toNat v) := by
  have h1 : ¬ (i.toInt < 0 ∨ a.length ≤ i.toNat) := by omega
  simp [lastore, h1, Spec]

end Java

/-! ## 6. Model 1: straight-line, one step that can throw -/

/-- `static int scale(int a, int b, int c) { int s = a + b; int q = s / c; int r = q << 2; return r + (s >> 31); }` -/
def scale (a b c : JInt) : JResult JInt := do
  let s := Java.iadd a b
  let q ← Java.idiv s c
  let r := Java.ishl q 2#32
  .ok (Java.iadd r (Java.ishr s 31#32))

/-- The value when the divisor is not zero, from the spec of `idiv` (hypothesis `c ≠ 0`) and the
arithmetic of the other steps. -/
theorem scale_spec (a b c : JInt) (hc : c ≠ 0#32) :
    Spec (scale a b c) (fun r => r = ((a + b).sdiv c <<< 2) + (a + b).sshiftRight 31) := by
  unfold scale
  jstep*
  simp only [r, s, Java.iadd, Java.ishl, Java.ishr, h_q]
  generalize (a + b).sdiv c = m
  bv_decide

/-- The exception when the divisor is zero. -/
theorem scale_zero (a b : JInt) :
    Spec (scale a b 0#32) (fun _ => False) (fun e => e = JExn.arith) := by
  unfold scale
  jstep*

#print axioms scale_spec
#print axioms scale_zero

/-! ## 7. Model 2: a loop in D2's form (`partial_fixpoint`) -/

structure Limbs where
  w : List JLong
  deriving Repr, DecidableEq

def Limbs.MASK : JLong := 0xFFFFFFF#64
def Limbs.SHIFT : JInt := 28#32

/-- PLAN §6.3's loop: `while (i < 4) { d = w[i] + carry; w[i] = d & MASK; carry = d >> 28; i++ }`.
Ends with `ok`, or with `throw` (`AIOOBE`) when the array is too short or `i` is negative. -/
def Limbs.norm.loop0 (this : Limbs) (carry : JLong) (i : JInt) : JResult (Limbs × JLong) := do
  if Java.icmplt i 4#32 then
    let wi ← Java.laload this.w i
    let d := Java.ladd wi carry
    let w' ← Java.lastore this.w i (Java.land d Limbs.MASK)
    Limbs.norm.loop0 { this with w := w' } (Java.lshr d Limbs.SHIFT) (Java.iadd i 1#32)
  else
    .ok (this, carry)
partial_fixpoint

/-- Facts about the operations that a proof needs and `omega` does not know; they would live in
`AchatesProof/BV.lean`. -/
theorem JInt.toInt_of_le {i : JInt} (h : i.toNat ≤ 4) : i.toInt = i.toNat :=
  BitVec.toInt_eq_toNat_of_lt (by omega)

theorem Java.icmplt_four {i : JInt} (h : i.toNat < 4) : Java.icmplt i 4#32 = true := by
  simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
  rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
  simp; omega

theorem Java.icmplt_four_not {i : JInt} (h : i.toNat = 4) : Java.icmplt i 4#32 = false := by
  have : i = 4#32 := BitVec.eq_of_toNat_eq (by simpa using h)
  subst this
  decide

/-- The loop's spec: from index `i` (at most 4) on, the loop masks the limbs, leaves the ones
before `i` alone and keeps the length; it neither throws nor diverges. -/
theorem Limbs.norm.loop0_spec :
    ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt),
      4 ≤ this.w.length → i.toNat + k = 4 →
      Spec (Limbs.norm.loop0 this carry i) (fun r =>
        r.1.w.length = this.w.length ∧
        (∀ j, j < i.toNat → r.1.w[j]? = this.w[j]?) ∧
        (∀ j v, i.toNat ≤ j → j < 4 → r.1.w[j]? = some v → v &&& ~~~Limbs.MASK = 0#64)) := by
  intro k
  induction k with
  | zero =>
    intro this carry i hlen hi
    rw [Limbs.norm.loop0.eq_1]
    simp only [Java.icmplt_four_not (by omega : i.toNat = 4), Bool.false_eq_true, ↓reduceIte]
    jstep*
    refine ⟨rfl, fun _ _ => rfl, ?_⟩
    intro j v h1 h2
    omega
  | succ k ih =>
    intro this carry i hlen hi
    have hint : i.toInt = i.toNat := JInt.toInt_of_le (by omega)
    rw [Limbs.norm.loop0.eq_1]
    simp (config := { zeta := false }) only [Java.icmplt_four (by omega : i.toNat < 4), ↓reduceIte]
    jstep* [ih] (disch := first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega))
    have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 := by
      simp only [Java.iadd, BitVec.toNat_add]; simp; omega
    rw [hi1] at h_r₂ h_r₃
    subst h_w'
    refine ⟨by simpa using h_r₁, ?_, ?_⟩
    · intro j hj
      rw [h_r₂ j (by omega)]
      simp [List.getElem?_set_ne (by omega : i.toNat ≠ j)]
    · intro j v h1 h2 hv
      by_cases hj : j = i.toNat
      · subst hj
        have hmid := h_r₂ i.toNat (by omega)
        simp [List.getElem?_set, (by omega : i.toNat < this.w.length)] at hmid
        rw [hmid] at hv
        cases hv
        simp [Java.land, BitVec.and_assoc]
      · exact h_r₃ j v (by omega) h2 hv

/-- The same without the induction parameter `k`: the form a caller uses, and the one `jstep`
finds (a lemma whose statement has an argument that unification cannot fix is not a spec). -/
theorem Limbs.norm.loop0_spec' (this : Limbs) (carry : JLong) (i : JInt)
    (hlen : 4 ≤ this.w.length) (hi : i.toNat ≤ 4) :
    Spec (Limbs.norm.loop0 this carry i) (fun r =>
      r.1.w.length = this.w.length ∧
      (∀ j, j < i.toNat → r.1.w[j]? = this.w[j]?) ∧
      (∀ j v, i.toNat ≤ j → j < 4 → r.1.w[j]? = some v → v &&& ~~~Limbs.MASK = 0#64)) :=
  Limbs.norm.loop0_spec (4 - i.toNat) this carry i hlen (by omega)

/-- The method around the loop, as the emitter writes it: the loop's tuple is destructured and
reordered. -/
def Limbs.norm (this : Limbs) : JResult (JLong × Limbs) := do
  let (this, carry) ← Limbs.norm.loop0 this 0#64 0#32
  .ok (carry, this)

/-- The method's spec, from the loop's. -/
theorem Limbs.norm_spec (this : Limbs) (hlen : 4 ≤ this.w.length) :
    Spec (Limbs.norm this) (fun r =>
      r.2.w.length = this.w.length ∧ ∀ j v, r.2.w[j]? = some v → j < 4 → v &&& ~~~Limbs.MASK = 0#64) := by
  unfold Limbs.norm
  jstep*
  refine ⟨h_r₁, ?_⟩
  intro j v hv hj
  exact h_r₃ j v (by simp) hj hv

#print axioms Limbs.norm.loop0_spec
#print axioms Limbs.norm_spec

/-! ## 8. Checks

**The specs say something.**  `Spec` is total (no `div`), and it separates results from exceptions:
a spec with the default exception clause (`False`) is false of a method that can throw. -/

theorem Spec.iff {α : Type u} {x : JResult α} {P : α → Prop} {Q : JExn → Prop} :
    Spec x P Q ↔ (∃ a, x = .ok a ∧ P a) ∨ (∃ e, x = .throw e ∧ Q e) := by
  cases x <;> simp [Spec]

example : ¬ Spec (JResult.div : JResult JInt) (fun _ => True) (fun _ => True) := by simp [Spec]

example : ¬ (∀ a b c : JInt, Spec (scale a b c) (fun _ => True)) := by
  intro h
  have hs : scale 1#32 1#32 0#32 = .throw .arith := by decide
  have := h 1#32 1#32 0#32
  rw [hs] at this
  exact this

/-- Nor does any `Spec` hold of a loop that never ends: `partial_fixpoint` makes it `div` (D2's
`spin_div`, repeated here to keep the file self-contained), and `Spec div _ _` is false. -/
def spin (i : JInt) : JResult JInt := spin (Java.iadd i 1#32)
partial_fixpoint

theorem JResult.admissible_eq_div {α : Type u} : admissible (fun (x : JResult α) => x = .div) := by
  change admissible fun x : FlatOrder (JResult.div : JResult α) => x = .mk _ .div
  apply admissible_flatOrder
  rfl

theorem spin_div : ∀ i, spin i = .div := by
  refine spin.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

example (i : JInt) (P : JInt → Prop) (Q : JExn → Prop) : ¬ Spec (spin i) P Q := by
  rw [spin_div]
  exact id

/-- The negative-index test of `laload` is redundant for arrays shorter than 2^31 (all Java
arrays): a negative `i` has `i.toNat ≥ 2^31`, so the lookup fails anyway.  This is why removing the
test is an equivalent mutant (`docs/notes/jstep.md`), and why D4's length bound would let an index
check be the single comparison `i.toNat < a.length`. -/
theorem Java.laload_neg_redundant (a : List JLong) (i : JInt) (hlen : a.length < 2 ^ 31)
    (h : i.toInt < 0) : a[i.toNat]? = none := by
  apply List.getElem?_eq_none
  rw [BitVec.toInt_eq_toNat_cond] at h
  split at h <;> omega

/-- The tactic on `if`, `throw` and the end of the computation. -/
def thrower (a : JInt) : JResult JInt := do
  if a = 0#32 then .throw .arith else .ok a

theorem thrower_exact (a : JInt) :
    Spec (thrower a) (fun r => a ≠ 0#32 ∧ r = a) (fun e => a = 0#32 ∧ e = JExn.arith) := by
  unfold thrower
  jstep*
  · exact ⟨h, rfl⟩
  · exact ⟨hn, rfl⟩

/-- A hypothesis in another form is not found by `assumption`: the obligation is left, after the
postcondition, for the user. -/
example (a b c : JInt) (hc : 0#32 ≠ c) : Spec (scale a b c) (fun _ => True) := by
  unfold scale
  jstep*
  · trivial
  · guard_target =ₛ c ≠ 0#32
    exact hc.symm

/-- A call with no spec is reported, not skipped. -/
def Java.ldiv (a b : JLong) : JResult JLong := if b = 0#64 then .throw .arith else .ok (a.sdiv b)

def needsSpec (a b : JLong) : JResult JLong := do
  let q ← Java.ldiv a b
  .ok q

/-- error: jstep: no spec for Java.ldiv a b -/
#guard_msgs in
example (a b : JLong) : Spec (needsSpec a b) (fun _ => True) := by
  unfold needsSpec
  jstep

/-- error: jstep: the goal is not a Spec: 1 = 1 -/
#guard_msgs in
example : 1 = 1 := by
  jstep

/-! **The models against the JDK** (Temurin 21.0.12.1+1; program and output in `docs/notes/jstep.md`).
`none` is `ArithmeticException`, out of band as in D1. -/

private def i32 (n : Int) : JInt := BitVec.ofInt 32 n
private def i64 (n : Int) : JLong := BitVec.ofInt 64 n

-- The operations copied from D1, on the edge rows of D1's JDK output (`docs/decisions.md` D1):
-- a copy that drifts from D1 fails here, not only in the models.
#guard [(1, 0, 1), (1, 1, 2), (1, 31, -2147483648), (1, 32, 1), (1, 33, 2), (1, 64, 1),
    (1, -1, -2147483648)].all fun (a, s, e) => Java.ishl (i32 a) (i32 s) == i32 e
#guard [(-2147483648, 31, -1), (-2147483648, 32, -2147483648), (-2147483648, 33, -1073741824),
    (-7, 1, -4), (7, 1, 3)].all fun (a, s, e) => Java.ishr (i32 a) (i32 s) == i32 e
#guard [(1, 0, 1), (1, 1, 0), (1, 63, 0), (1, 64, 1), (1, 65, 0), (1, -1, 0), (-1, 0, -1),
    (-1, 63, -1), (-1, 64, -1), (-1, -1, -1), (-9223372036854775808, 63, -1),
    (-9223372036854775808, 64, -9223372036854775808),
    (-9223372036854775808, 65, -4611686018427387904)].all fun (a, s, e) =>
  Java.lshr (i64 a) (i32 s) == i64 e
#guard [(-1, 2, some 0), (7, 0, none), (7, -2, some (-3)), (-7, 2, some (-3)), (-7, -2, some 3),
    (-2147483648, 0, none), (-2147483648, -1, some (-2147483648))].all fun (a, b, e) =>
  Java.idiv (i32 a) (i32 b) == match e with | some v => .ok (i32 v) | none => .throw .arith

private def scaleRows : List (Int × Int × Int × Option Int) :=
  [(7, 5, 2, some 24), (7, 5, 0, none), (-7, 2, 2, some (-9)), (-8, -1, 2, some (-17)),
   (1, 2, 0, none), (0, 0, 0, none), (0, 0, 1, some 0),
   (-2147483648, 0, -1, some (-1)), (-2147483648, 0, 1, some (-1)),
   (2147483647, 1, 1, some (-1)), (2147483647, 1, -1, some (-1)),
   (2147483647, 0, 2147483647, some 4), (-1, 0, -2147483648, some (-1)),
   (-2147483648, -2147483648, 3, some 0), (100, -101, 7, some (-1)),
   (5, -6, -2147483648, some (-1)), (2, 3, -1, some (-20)), (-2, -3, 1, some (-21)),
   (1000000, 1000000, 3, some 2666664)]

-- the model
#guard scaleRows.all fun (a, b, c, e) =>
  scale (i32 a) (i32 b) (i32 c) == match e with | some v => .ok (i32 v) | none => .throw .arith
-- the statement of `scale_exact`, evaluated: it holds of the JDK's outcome
#guard scaleRows.all fun (a, b, c, e) =>
  match e with
  | some v => i32 c != 0#32 && i32 v == ((i32 a + i32 b).sdiv (i32 c) <<< 2) + (i32 a + i32 b).sshiftRight 31
  | none => i32 c == 0#32

private def L (xs : List JLong) : Limbs := ⟨xs⟩

-- the loop: values from the JDK oracle of D2 (same loop, `docs/decisions.md` D2)
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 5 0 == .ok (L [6, 2, 3, 4], 0)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0, 0, 0]) 1 0 == .ok (L [0, 1, 0, 0], 0)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]) 1 0 == .ok (L [0, 0, 0, 0], 1)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]) 0 0 ==
  .ok (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF], 0)
#guard Limbs.norm.loop0 (L [-1, 0, 0, 0]) 0 0 == .ok (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF], -1)
#guard Limbs.norm.loop0 (L [0x8000000000000000, 0, 0, 0]) 0 0 == .ok (L [0, 0, 268435328, 268435455], -1)
#guard Limbs.norm.loop0 (L [1, 2, 3, 4, 9]) 0 0 == .ok (L [1, 2, 3, 4, 9], 0)
#guard Limbs.norm.loop0 (L []) 7 4 == .ok (L [], 7)
#guard Limbs.norm.loop0 (L []) 7 0x7FFFFFFF == .ok (L [], 7)
#guard Limbs.norm.loop0 (L [1, 2, 3]) 0 0 == .throw .aioobe
#guard Limbs.norm.loop0 (L []) 0 0 == .throw .aioobe
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 0 (-1) == .throw .aioobe
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 0 0x80000000 == .throw .aioobe
-- the method around it
#guard Limbs.norm (L [1, 2, 3, 4]) == .ok (0, L [1, 2, 3, 4])
#guard Limbs.norm (L [-1, 0, 0, 0]) == .ok (-1, L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF])
#guard Limbs.norm (L [1]) == .throw .aioobe

/-! ## 9. Exact behavior in one statement

`Java.idiv_full` describes `idiv` without a precondition: which outcome, and when.  With it the
spec of `scale` says exactly when the method returns and when it throws.  It is declared last so
that it is not among the specs the proofs above pick from; the tactic is told to use it. -/

theorem Java.idiv_full (a b : JInt) :
    Spec (Java.idiv a b) (fun r => b ≠ 0#32 ∧ r = a.sdiv b) (fun e => b = 0#32 ∧ e = JExn.arith) := by
  by_cases h : b = 0#32 <;> simp [Java.idiv, h, Spec]

theorem scale_exact (a b c : JInt) :
    Spec (scale a b c)
      (fun r => c ≠ 0#32 ∧ r = ((a + b).sdiv c <<< 2) + (a + b).sshiftRight 31)
      (fun e => c = 0#32 ∧ e = JExn.arith) := by
  unfold scale
  jstep* [Java.idiv_full]
  refine ⟨h_q₁, ?_⟩
  simp only [r, s, Java.iadd, Java.ishl, Java.ishr, h_q₂]
  generalize (a + b).sdiv c = m
  bv_decide

#print axioms scale_exact

end D3
