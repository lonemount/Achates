import AchatesProof.Tv.LoopInduction
import Lean

/-! Small proof constructors for the two least-fixed-point inductions. They
build the admissibility proof from universal quantifiers, function evaluation
and a bottom-strict observation. No method body is abstracted here. -/
namespace AchatesProof.Tv.Induction
open Lean Meta

/-- Build the ordinary pointwise function order explicitly. Its leaf is the
library's flat JResult order; no instance-search limit or local order changes. -/
private partial def functionOrder (type : Expr) : MetaM Expr := do
  let type ← whnf type
  if type.isForall then
    return ← withLocalDeclD type.bindingName! type.bindingDomain! fun x => do
      let body := type.bindingBody!.instantiate1 x
      let family ← mkLambdaFVars #[x] body
      let instances ← mkLambdaFVars #[x] (← functionOrder body)
      mkAppOptM ``Lean.Order.instCCPOPi #[some type.bindingDomain!,some family,some instances]
  if type.isAppOfArity ``JResult 1 then
    return ← mkAppOptM ``JResult.instCCPO #[some type.appArg!]
  synthInstance (← mkAppM ``Lean.Order.CCPO #[type])

/-- The admissibility proposition with its ordinary function-order instances
resolved at the current limits. No new order or local instance is installed. -/
def admissibleType (motive : Expr) : MetaM Expr := do
  let type ← whnf (← inferType motive)
  unless type.isForall do throwError "induction motive is not a function"
  mkAppOptM ``Lean.Order.admissible #[some type.bindingDomain!,some (← functionOrder type.bindingDomain!),some motive]

private partial def liftApplication (function : Expr) (args : Array Expr)
    (predicate proof : Expr) : MetaM Expr := do
  if args.isEmpty then return proof
  let partialApp := mkAppN function args.pop
  let arg := args.back!
  let ty ← whnf (← inferType partialApp)
  unless ty.isForall do throwError "induction projection is not a function"
  let (family,resultFamily,instances) ← withLocalDeclD `argument ty.bindingDomain! fun x => do
    let result := ty.bindingBody!.instantiate1 x
    pure (← mkLambdaFVars #[x] predicate,← mkLambdaFVars #[x] result,
      ← mkLambdaFVars #[x] (← functionOrder result))
  let proof ← mkAppOptM ``Lean.Order.admissible_apply
    #[some ty.bindingDomain!,some resultFamily,some instances,some family,some arg,some proof]
  let predicate ← withLocalDeclD `function (← inferType partialApp) fun f => do
    mkLambdaFVars #[f] (mkApp predicate (mkApp f arg))
  liftApplication function args.pop predicate proof

/-- Construct a checked admissibility certificate for a universally quantified
one-way observation. Exactly one application of the approximant is observed
at a leaf; all other computations stay fixed during this induction. -/
private partial def admissibleCore (motive order : Expr) : MetaM Expr := do
  lambdaTelescope motive fun xs body => do
    unless xs.size == 1 do throwError "expected one induction approximant"
    let approx := xs[0]!
    if body.isForall then
      return ← forallBoundedTelescope body (some 1) fun ys tail => do
        let sub ← mkLambdaFVars #[approx] tail
        let proof ← admissibleCore sub order
        let family ← mkLambdaFVars #[approx,ys[0]!] tail
        mkAppOptM ``Lean.Order.admissible_pi
          #[some (← inferType approx),some order,none,some family,some (← mkLambdaFVars ys proof)]
    if body.isAppOfArity ``And 2 then
      let left ← mkLambdaFVars #[approx] body.getAppArgs[0]!
      let right ← mkLambdaFVars #[approx] body.getAppArgs[1]!
      return ← mkAppOptM ``Lean.Order.admissible_and
        #[some (← inferType approx),some order,some left,some right,
          some (← admissibleCore left order),some (← admissibleCore right order)]
    let application? := body.find? fun e => e.getAppFn == approx
    let some application := application? | throwError "motive does not observe its approximant"
    let predicate ← withLocalDeclD `result (← inferType application) fun value => do
      let leaf := body.replace fun e => if e == application then some value else none
      if leaf.containsFVar approx.fvarId! then
        throwError "induction leaf observes more than one approximant application"
      mkLambdaFVars #[value] leaf
    let resultType ← whnf (← inferType application)
    unless resultType.isAppOfArity ``JResult 1 do throwError "induction result is not JResult"
    -- `Converges` is a pair of implications. Let the ordinary library's
    -- bottom certificate discharge it after the strict observation reduces.
    let proof ← mkFreshExprMVar (← admissibleType predicate)
    let goals ← proof.mvarId!.apply (← mkConstWithFreshMVarLevels ``Lean.Order.admissible_flatOrder)
    unless goals.length == 1 do throwError "unexpected flat-order induction obligations"
    let g := goals.head!
    -- A `cases` on the impossible equality closes both convergence clauses;
    -- this uses no computation of a model or of the interpreter's fixed point.
    let branches ← g.apply (mkConst ``And.intro)
    for branch in branches do
      let (_, branch) ← branch.intro `value
      let (eq, branch) ← branch.intro `impossible
      let subgoals ← branch.cases eq
      unless subgoals.isEmpty do throwError "observation is not bottom-strict"
    liftApplication approx application.getAppArgs predicate (← instantiateMVars proof)

/-- Construct the same checked bottom-strict observation certificate with
the standard function order supplied explicitly, at the default limits. -/
def admissible (motive : Expr) : MetaM Expr := do
  let type ← whnf (← inferType motive)
  unless type.isForall do throwError "induction motive is not a function"
  admissibleCore motive (← functionOrder type.bindingDomain!)

end AchatesProof.Tv.Induction
