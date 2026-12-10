import AchatesProof.SpecAttr

namespace AchatesProof
open Lean Meta Elab Tactic
namespace JStep

/-- Head normal form of a monadic term: metavariables, beta, matchers on constructors. -/
partial def headNorm (e : Expr) : MetaM Expr := do
  let e ← instantiateMVars e
  let e := e.consumeMData
  if e.getAppFn.isFVar then
    if let some v := (← e.getAppFn.fvarId!.getDecl).value? then
      return ← headNorm (mkAppN v e.getAppArgs)
  if e.isHeadBetaTarget then return ← headNorm e.headBeta
  match ← reduceMatcher? e with
  | .reduced e' => headNorm e'
  | _ => return e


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
  disch : TacticM Unit := do evalTactic (← `(tactic| first | assumption | omega | (simp_all <;> fail)))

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
  let mut fallback : Option Expr := none
  for pf in ← candidates cfg.extra m do
    let s ← saveState
    if let some f ← tryCandidate pf m then
      let mut left := []
      for h in f.pre do
        left := left ++ (← runOn h cfg.disch)
      if left.isEmpty then return some { f with open_ := [] }
      if fallback.isNone then fallback := some pf
    s.restore
  if let some pf := fallback then
    if let some f ← tryCandidate pf m then
      let mut left := []
      for h in f.pre do
        left := left ++ (← runOn h cfg.disch)
      return some { f with open_ := left }
  return none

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
  let n ← g.withContext do
    let mut n' := n
    let mut i := 1
    while (← getLCtx).any (fun d => d.userName == n' || d.userName == hypName n') do
      n' := subName n i
      i := i + 1
    pure n'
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
  let call ← headNorm (if isBind then x.getArg! 4 else x)
  if isBind && (call.isAppOfArity ``Pure.pure 4 || call.isAppOfArity ``JResult.ok 2) then
    let hs ← applyRule g ``Spec.pure_bind
    return { main := [hs.back!] }
  let some found ← findSpec cfg call
    | if (← isMatcherApp call) || call.isAppOfArity ``ite 5 || call.isAppOfArity ``dite 5 then
        let goals ← runOn g (evalTactic (← `(tactic| split)))
        unless goals == [g] do return { main := goals }
      throwError "jstep: no spec for {call}"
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
      | none =>
        let remaining ← g.withContext do
          if (parseSpec? (← instantiateMVars (← g.getType))).isSome then return [g]
          runOn g cfg.disch
        go rest (done ++ remaining.toArray) sides fuel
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


end AchatesProof
