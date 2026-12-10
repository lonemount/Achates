-- achates-fixture
-- source: review:M1-T3
-- feature: D2 bottom check (`AchatesProof/FixpointCheck.lean`): the instance of `Lean.Order.fix`, not a mention
-- verdict: ACCEPT             (this file must elaborate without error)
-- evidence: lean              (run.sh runs it with `lake env lean` after `lake build AchatesProof`)
-- compilers: lean v4.34.1
import Lean
import AchatesExec
import AchatesProof.Result
import AchatesProof.FixpointCheck
import AchatesProof.Fixpoint
import AchatesProof.FixpointNegative
open Lean Meta Elab Command Lean.Order

/-!
Property: `#assert_jresult_fixpoint f` (and the module scan) fails for every `partial_fixpoint`
definition whose bottom is not `div`. The check on the branch reads the elaborated value and
accepts it when the value *mentions* `JResult.instCCPO` anywhere. That is weaker than "the
`CCPO` instance `Lean.Order.fix` was given is ours": a definition whose result type resolves to
another instance passes as soon as its body mentions `JResult.instCCPO` for any reason.
`spinSmuggle` below is such a definition. Its bottom is `ok 0`, provably (`spinSmuggle_ok`, the
same proof that `FixpointNegative.spinOther_ok` uses), and `#must_reject spinSmuggle` requires the
check to say so. On branch `M1-T3` it does not.

The second half shows the fix is small: read the instance argument of every `Lean.Order.fix`
application in the value (`fixInstances`), and accept it only when it is built from
`JResult.instCCPO`, through `instCCPOPi` (a function-typed result) and `instCCPOPProd` (the packed
definition of a `mutual` block). `#fix_instances` classifies the seven shapes of `Fixpoint.lean`
and the negative ones with that rule; the outputs are pinned.
-/

section
local instance otherBottom : CCPO (JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.ok 0#32)))
/-- The body mentions `JResult.instCCPO` (here an unused `let`; any mention does, at any type),
while the instance `partial_fixpoint` resolves for the declared result type is `otherBottom`. -/
def spinSmuggle (i : JInt) : JResult JInt :=
  let _ := (JResult.instCCPO : CCPO (JResult JLong))
  spinSmuggle (Java.iadd i 1#32)
partial_fixpoint
end

/-- The loop that never ends is `ok 0`, not `div`: the bottom is not ours. -/
theorem spinSmuggle_ok : ∀ i, spinSmuggle i = .ok 0#32 := by
  refine spinSmuggle.fixpoint_induct (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i
    exact ih _

/-- info: 'spinSmuggle_ok' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms spinSmuggle_ok

/-- `#must_reject f`: fails unless the branch's check (`AchatesProof.FixpointCheck.problem`) reports
a problem for `f`. Independent of the message text, so it survives a reworded check. -/
elab "#must_reject " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.problem c with
  | some _ => pure ()
  | none => throwErrorAt id
      "{c}: the bottom check accepts a definition whose bottom is provably ok 0 (spinSmuggle_ok)"

/-- The module scan sees `spinSmuggle` (its value contains `Lean.Order.fix`), so its verdict is
`problem`'s: the scan form has the same hole. -/
elab "#scan_sees " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  unless (← AchatesProof.FixpointCheck.moduleFixpoints).contains c do
    throwErrorAt id "{c}: not found by the module scan"

#scan_sees spinSmuggle
#must_reject spinSmuggle

/-! ### A check that reads the instance `fix` was given (reference, not product code) -/

/-- The `CCPO` instance argument of every `Lean.Order.fix` application in `e`. -/
partial def fixInstances (e : Expr) : Array Expr :=
  let here := if e.isAppOfArity ``Lean.Order.fix 4 then #[e.getArg! 1] else #[]
  match e with
  | .app f a => here ++ fixInstances f ++ fixInstances a
  | .lam _ t b _ | .forallE _ t b _ => here ++ fixInstances t ++ fixInstances b
  | .letE _ t v b _ => here ++ fixInstances t ++ fixInstances v ++ fixInstances b
  | .mdata _ b | .proj _ _ b => here ++ fixInstances b
  | _ => here

/-- Strip the lambdas of an instance family `fun x => inst`. -/
partial def stripLams : Expr → Expr
  | .lam _ _ b _ => stripLams b
  | e => e

/-- An instance built from `JResult.instCCPO` only: directly, under `instCCPOPi` (the result is a
function into `JResult _`), or under `instCCPOPProd` (the packed `mutual` definition). -/
partial def instOk (e : Expr) : Bool :=
  if e.isAppOf ``JResult.instCCPO then true
  else if e.isAppOf ``Lean.Order.instCCPOPi then
    match e.getAppArgs.back? with
    | some b => instOk (stripLams b)
    | none => false
  else if e.isAppOf ``Lean.Order.instCCPOPProd then
    let args := e.getAppArgs
    args.size == 4 && instOk args[2]! && instOk args[3]!
  else false

/-- `#fix_instances f`: the head constant of each `fix` instance in the value of `f` (and of the
packed `mutual` definition it projects from), with the verdict of `instOk`. -/
elab "#fix_instances " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  let (_, vals) ← AchatesProof.FixpointCheck.fixpointValues c
  let insts := vals.flatMap fixInstances
  if insts.isEmpty then logInfo m!"{c}: no fix"
  for i in insts do
    let head := i.getAppFn.constName?.getD `anonymous
    logInfo m!"{c}: fix under {head}, ours={instOk i}"

/-- info: AchatesProof.Fixpoint.spin: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.spin
/-- info: AchatesProof.Fixpoint.spinLong: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.spinLong
/-- info: AchatesProof.Fixpoint.spinUnit: fix under JResult.instCCPO, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.spinUnit
/-- info: AchatesProof.Fixpoint.search: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.search
/-- info: AchatesProof.Fixpoint.alwaysThrow: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.alwaysThrow
/-- info: AchatesProof.Fixpoint.isEven: fix under Lean.Order.instCCPOPProd, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.isEven
/-- info: AchatesProof.Fixpoint.isOdd: fix under Lean.Order.instCCPOPProd, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.isOdd
/-- info: AchatesProof.Fixpoint.spinAbbrev: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances AchatesProof.Fixpoint.spinAbbrev

-- The shapes that must fail: the fallback ones (their instance is a `Nonempty`-derived one under
-- `instCCPOPi`), the shadowing one, and the smuggled one.
/-- info: AchatesProof.FixpointNegative.spinDef: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances AchatesProof.FixpointNegative.spinDef
/-- info: AchatesProof.FixpointNegative.spinPair: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances AchatesProof.FixpointNegative.spinPair
/-- info: AchatesProof.FixpointNegative.spinInt: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances AchatesProof.FixpointNegative.spinInt
/-- info: AchatesProof.FixpointNegative.spinOther: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances AchatesProof.FixpointNegative.spinOther
/-- info: spinSmuggle: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances spinSmuggle

/-! ### Shapes tried that reach `div` (pointwise) and pass both checks: not findings -/

/-- A function-typed result: the bottom is `fun _ => div`. -/
def spinFun (i : JInt) : JInt → JResult JInt := fun j => spinFun (Java.iadd i 1#32) j
partial_fixpoint
/-- `ExceptT` over `JResult` is `JResult (Except _ _)`: the bottom is `div`, and the branch's check
accepts it. The reference rule does not (`ExceptT` is a `def`, so the result type is not `JResult _`
up to reducible unfolding, which is the rule of `docs/naming.md`): a difference in strictness, not
in soundness. -/
def spinExc (i : JInt) : ExceptT String JResult JInt := spinExc (Java.iadd i 1#32)
partial_fixpoint
#assert_jresult_fixpoint spinFun spinExc
/-- info: spinFun: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances spinFun
/-- info: spinExc: fix under Lean.Order.instCCPOPi, ours=false -/
#guard_msgs in #fix_instances spinExc

/-- A `×'` (`PProd`) of results has a core instance with bottom `⟨div, div⟩`: not `JResult _`, so
outside the rule of `docs/naming.md`, but no bottom other than `div` in either component. The
check accepts it; pinned as the boundary, not as a failure. -/
def spinPProd (i : JInt) : JResult JInt ×' JResult JInt := spinPProd (Java.iadd i 1#32)
partial_fixpoint
#assert_jresult_fixpoint spinPProd
/-- info: spinPProd: fix under Lean.Order.instCCPOPi, ours=true -/
#guard_msgs in #fix_instances spinPProd
