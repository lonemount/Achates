import ProofRegression.GcdIter
import ProofRegression.GcdRec
import ProofRegression.WrapSum
import ProofRegression.GcdSubtract

/-!
# The four statements of M8-T3a, pinned (review set M8-T3a)

Each statement below is written by the reviewer from its schema (`docs/promise/proof-templates.md` v6, section 3) with the holes of
the review request (its table "The four statements", and round 2's `fn`); `#rv3a_pin` elaborates it and requires the theorem's type
to be the same term after beta reduction and after each `match` auxiliary is replaced by its definition (binder names aside), not
only one definitionally equal to it, and the theorem's `achates_template` to name the template. A statement changed later (a
stronger `pre`, a `spec` through a definition of the prover's, another `fn`) is a change the review has not read, and this file
fails until the reviewer pins the new one. A `match` in a hole is elaborated as a closed term before the theorem exists, so its
auxiliary is a private constant of the prover's module; the pin compares what it is, not what it is called.

`equivModel`'s `fn` is `ProofRegression.GcdSubtract.euclid`, a function of the statement's module. Section 3.4 leaves to the reader
whether it does its own work; `#rv3a_eqn` pins its defining equation, and `#rv3a_own` requires that nothing it is built from, at any
depth, is a constant of a model module or of another file of the suite, and that it rests on Lean's three standard axioms only.
What `euclid` computes, and what the theorem's name says, are in `Euclid.lean`.
-/

open Lean Elab Command Meta

/-- Replaces each application of a `match` auxiliary by its definition applied to the arguments, then beta-reduces. -/
def ReviewM8T3a.unfoldMatchers (e : Expr) : MetaM Expr := do
  let e ← transform e (post := fun e => do
    if let .const c us := e.getAppFn then
      if (← isMatcher c) then
        let info ← getConstInfo c
        if let some v := info.value? then
          return .visit ((v.instantiateLevelParams info.levelParams us).beta e.getAppArgs)
    return .done e)
  Core.betaReduce e

elab "#rv3a_pin " thm:ident " template " k:str " : " ty:term : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload thm
  let env ← getEnv
  match AchatesProof.templateOf? env n with
  | some (kind, _) =>
    unless kind == k.getString do throwError "{n}: template {kind}, want {k.getString}"
  | none => throwError "{n}: no achates_template"
  liftTermElabM do
    let want ← Term.elabType ty
    Term.synthesizeSyntheticMVarsNoPostponing
    let want ← ReviewM8T3a.unfoldMatchers (← Core.betaReduce (← instantiateMVars want))
    let have_ ← ReviewM8T3a.unfoldMatchers (← Core.betaReduce (← getConstInfo n).type)
    unless want == have_ do
      throwError "{n}: the statement is not the one this review read:{indentExpr have_}\nwant:{indentExpr want}"
    logInfo m!"pinned {n} ({k.getString})"

/-- `#rv3a_eqn f : t`: the equation Lean generated from `f`'s definition (`f.eq_1`, the one equation of a definition by one
right-hand side) has the type `t`, term for term after beta reduction; so `f` is the function the review read. -/
elab "#rv3a_eqn " f:ident " : " ty:term : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload f
  liftTermElabM do
    let some eqs ← getEqnsFor? n | throwError "{n}: no equations"
    unless eqs.size == 1 do throwError "{n}: {eqs.size} equations, want 1"
    let want ← Term.elabType ty
    Term.synthesizeSyntheticMVarsNoPostponing
    let want ← Core.betaReduce (← instantiateMVars want)
    let have_ ← Core.betaReduce (← getConstInfo eqs[0]!).type
    unless want == have_ do
      throwError "{n}: the definition is not the one this review read:{indentExpr have_}\nwant:{indentExpr want}"
    logInfo m!"equation {n}"

/-- `#rv3a_own f`: the constants `f` is built from (its type and value, theirs, and so on: the walk `#print axioms` makes) include
no constant of a module under `ProofRegression` (a model module, `ProofRegression.Models.…`, or another file of the suite) but `f`
and its auxiliaries in `f`'s module (`f._unary`, `f._unary._proof_1`, ...), no constant named under `tricky` (the fixtures'
package), and it rests on `propext`, `Classical.choice` and `Quot.sound` only (no other declared axioms). -/
elab "#rv3a_own " f:ident : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload f
  let env ← getEnv
  let mut seen : NameSet := {}
  let mut todo := #[n]
  let mut bad : Array Name := #[]
  let modOf := fun (c : Name) => (env.getModuleIdxFor? c).map (env.header.moduleNames[·.toNat]!)
  while h : todo.size > 0 do
    let c := todo.back
    todo := todo.pop
    if seen.contains c then continue
    seen := seen.insert c
    let some ci := env.find? c | throwError "{c}: not in the environment"
    let inPR := (modOf c).any (`ProofRegression).isPrefixOf || (`tricky).isPrefixOf c
    let own := modOf c == modOf n && n.isPrefixOf c
    let odd := ci matches .axiomInfo _ && ![``propext, ``Classical.choice, ``Quot.sound].contains c
    if odd || (inPR && !own) then bad := bad.push c
    todo := todo ++ ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants) |>.getD #[])
  unless bad.isEmpty do throwError "{n} is built from {bad}"
  logInfo m!"own {n} ({seen.size} constants, none of a model or another file of the suite, standard axioms only)"

-- funCorrect: theorem $thm $binders* (hpre : $pre $args*) : $model $args* = _root_.JResult.ok ($spec $args*)
#rv3a_pin ProofRegression.GcdIter.gcdEuclid_correct template "funCorrect" :
  ∀ (a : JInt) (b : JInt), (0 ≤ a.toInt ∧ 0 ≤ b.toInt) →
    _root_.tricky.AlgoGcdIter.gcdEuclid a b = _root_.JResult.ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))

#rv3a_pin ProofRegression.GcdRec.gcd_correct template "funCorrect" :
  ∀ (a : JInt) (b : JInt), (0 ≤ a.toInt ∧ 0 ≤ b.toInt) →
    _root_.tricky.RecursionGcd.gcd a b = _root_.JResult.ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))

#rv3a_pin ProofRegression.WrapSum.sum_correct template "funCorrect" :
  ∀ (a : JArrayRef JInt), a.isSome = true →
    _root_.tricky.AlgoWrapSum.sum a = _root_.JResult.ok
      (match a with | some arr => BitVec.ofInt 32 (arr.val.map BitVec.toInt).sum | none => 0#32)

-- equivModel: theorem $thm $binders* (hpre : $pre $args*) : $fn $args* = $model $args*
#rv3a_pin ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid template "equivModel" :
  ∀ (a : JInt) (b : JInt), (0 < a.toInt ∧ 0 < b.toInt) →
    ProofRegression.GcdSubtract.euclid a b = _root_.tricky.AlgoGcdIter.gcdSubtract a b

-- The consumer's function: Euclid's remainder algorithm on the values read unsigned (`%` is `BitVec.umod`), and nothing else.
#rv3a_eqn ProofRegression.GcdSubtract.euclid :
  ∀ (a b : JInt), ProofRegression.GcdSubtract.euclid a b =
    if b = 0#32 then _root_.JResult.ok a else ProofRegression.GcdSubtract.euclid b (a % b)
#rv3a_own ProofRegression.GcdSubtract.euclid

