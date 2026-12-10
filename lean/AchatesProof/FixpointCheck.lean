import Lean
import AchatesExec

/-!
# The check that a loop's bottom is `div`

A loop or a recursive method is a `partial_fixpoint` definition over `JResult` (PLAN D2). The
elaborator computes its value in the order given by a `Lean.Order.CCPO` instance for the result
type, and `JResult.instCCPO` puts `div` at the bottom, so that a loop that never ends is `div`.

**`partial_fixpoint` does not fail when it finds no `CCPO` instance.** It logs a trace message and
takes an arbitrary inhabitant of the result type as the bottom. Then the definition is accepted, no
error and no warning, and nothing can be proved about a loop that never ends
(`docs/notes/partial-fixpoint.md`; the M0-T5 review, `tests/fixtures/review/M0-T5/Fallback.lean`).
It happens when the declared result type hides `JResult` from instance search (a `def` synonym for
`JResult _`, a product of results, a plain scalar), and a local `CCPO` instance for `JResult` with
another bottom is picked over ours.

The commands here read the elaborated value of a definition, which contains
`Lean.Order.fix ... <instance> ...`, and fail unless **the instance `Lean.Order.fix` was given**, in
every application of it in the value, is `JResult.instCCPO` or is assembled from it by the
structural instances of `Lean.Order` whose bottom is the bottom of their arguments (`structural`
below). A value that merely *mentions* `JResult.instCCPO` somewhere is not enough: a shadowing
instance plus an unused `let _ := (JResult.instCCPO : CCPO _)` would pass such a test while the loop
that never ends is `ok 0`
(`tests/fixtures/review/M1-T3/BottomSmuggle.lean`; `FixpointNegative.lean`, `spinSmuggle`). The
value must also not use `Classical.ofNonempty` (the fallback bottom, reported with its own message).
Anything the check cannot read (a local instance, a `let`, a `def` that unfolds to ours, a `fix` with
no instance argument) fails: soundness over coverage.

* `#assert_jresult_fixpoint f g ...` checks the named definitions.
* `#assert_all_jresult_fixpoints` checks every definition of the current module whose value
  contains `Lean.Order.fix`, and reports how many it checked.
* `#assert_all_jresult_fixpoints_in M N ...` is the same for the modules `M`, `N`, ... that the
  current file *imports*. It is what the build of a generated package calls (M2-T3c): a generated
  module imports `AchatesExec` only (D7), so the check is a file of its own that imports the
  package's modules and this module. **Name every module of the package** (`Types Consts Funs`): a
  module that is not named is not read, and a method of `Funs` that calls a loop of `Consts` is a
  plain definition, so the scan of `Funs` alone cannot see the loop. It also reports how many
  `partial_fixpoint` functions it found, to be compared with the number of `partial_fixpoint` lines
  of the text (see "What a scan counts").

A definition made by `partial_fixpoint` in a `mutual` block is packed into one definition
`<first>.mutual`; the other functions of the block project from it. The check on a function
follows those references.

**The root shape** (decision "M2-T3a"). What the elaborator makes of a `partial_fixpoint` definition
is, under its leading lambdas, `Lean.Order.fix` applied to its arguments (a function by itself, or the
packed `<first>.mutual` of a block), or, for the other functions of a block and for a function whose
arguments it reordered, a projection of such a definition applied to bound variables and nothing else
(`isEven.mutual.1`, `(m1.mutual k).2.1`, `spinFun.mutual a i`; Lean v4.34.1, `#print`). A definition
whose value mentions `Lean.Order.fix` and is neither is rejected: a plain
`def` that wraps a hand-assembled `fix` (the review of M1-T3, `FixInstance.lean`, `wrapped`) can
map `div` to anything, and the instance check alone sees nothing wrong with it. The emitter writes no
`Lean.Order.fix` of its own, so the rule costs no coverage; if a later toolchain changes the shape the
scan fails closed, and `Fixpoint.lean` pins the shapes that stop it.

**Opaque constants.** A `partial def` is an `opaque` constant: a loop that no proof can unfold and
that has no bottom to check. The scans reject every opaque constant of the scanned modules (a
generated package has none), so a loop cannot escape the check by being written as `partial def`.

**What a scan counts.** A scan *checks* (runs `problem` on) each definition whose value mentions
`Lean.Order.fix` (loops, recursive methods, and the packed definition of each `mutual` block), and
each *stray*: a member of a block whose packed definition is not among the constants scanned (the
block is in a module the scan was not told to read, or, for the current-module scan, in an imported
one). A member's own value has no `Lean.Order.fix`, but `problem` follows its reference to the block,
wherever the block is, so a counted function is always a checked one (the review of M2-T3a, round 1,
`CheckFunsOnly.lean`). A member whose block is scanned is not checked again: the block's message
covers it. `checked` is the number of definitions checked, strays included.
`functions` is the number of `partial_fixpoint` functions: the definitions of the root shape that
are not the packed definition of a block, plus the members of the blocks. A `partial_fixpoint` line of
the source gives **at most** one function: Lean drops the keyword on a function of a `mutual` block
that is not in the recursive cycle (warning "unused `partial_fixpoint`, function is not recursive")
and makes a plain `def`, so `functions` can be smaller than the number of such lines, never larger
(`tests/fixtures/review/M2-T3a/lean/ReviewM2T3a/Shapes.lean`, `u1`).
-/

open Lean Meta Elab Command

namespace AchatesProof.FixpointCheck

/-- Does `e` mention the constant `c`? -/
def mentions (e : Expr) (c : Name) : Bool := (e.find? (·.isConstOf c)).isSome

private def isMutualName : Name → Bool
  | .str _ "mutual" => true
  | _ => false

/-- The value of `c`, and the values of the packed `mutual` definitions it refers to. -/
partial def fixpointValues (c : Name) (seen : NameSet := {}) : MetaM (NameSet × Array Expr) := do
  if seen.contains c then return (seen, #[])
  let mut seen := seen.insert c
  let some v := (← getConstInfo c).value? | return (seen, #[])
  let mut vals := #[v]
  for d in v.getUsedConstants do
    if isMutualName d then
      let (s, vs) ← fixpointValues d seen
      seen := s
      vals := vals ++ vs
  return (seen, vals)

/-- The instances of `Lean.Order` that build a `CCPO` from the `CCPO` instances they take and add no
bottom of their own: `instCCPOPi` (pointwise), `instCCPOPProd` (componentwise), and the four monad
transformers, each of which is `instCCPOPi` or the instance of the inner monad at a pair/option/
`Except` type (`#print Lean.Order.instCCPOExceptT` and the others, Lean v4.34.1). The other
instances of `Lean.Order` are left out on purpose: `FlatOrder.instCCPO` has the bottom it is given,
`Option` has `none`, and `ST`, `IO`, `EIO` take `Classical.ofNonempty`. -/
def structural : List Name :=
  [``Lean.Order.instCCPOPi, ``Lean.Order.instCCPOPProd, ``Lean.Order.instCCPOExceptT,
   ``Lean.Order.instCCPOOptionT, ``Lean.Order.instCCPOStateT, ``Lean.Order.instCCPOReaderT]

/-- The number of binders in the type of the constant `c`, and the positions of the
instance-implicit ones among them. -/
def instBinders (c : Name) : MetaM (Nat × Array Nat) := do
  let mut ty := (← getConstInfo c).type
  let mut n := 0
  let mut insts := #[]
  while ty.isForall do
    if ty.bindingInfo!.isInstImplicit then insts := insts.push n
    n := n + 1
    ty := ty.bindingBody!
  return (n, insts)

/-- The body of an instance family `fun x => inst` (an instance of `∀ x, CCPO (β x)`), without
metadata. -/
partial def instBody : Expr → Expr
  | .lam _ _ b _ => instBody b
  | .mdata _ b => instBody b
  | e => e

/-- Why the `CCPO` instance `e` is not ours, or `none` when it is `JResult.instCCPO` or a
`structural` instance whose instance arguments are ours, recursively. The answer names the
constant the instance is built from. -/
partial def badInstance (e : Expr) : MetaM (Option String) := do
  let e := instBody e
  let .const c _ := e.getAppFn
    | return some "a local instance or a term that is not an instance constant"
  if c == ``JResult.instCCPO then return none
  unless structural.contains c do return some s!"{c}"
  let (arity, insts) ← instBinders c
  let args := e.getAppArgs
  -- Defensive: a well-typed `CCPO` instance is fully applied. This keeps `args[i]!` from panicking.
  if args.size != arity then return some s!"{c} (not fully applied)"
  for i in insts do
    if let some bad ← badInstance args[i]! then return some bad
  return none

/-- The instance argument of every occurrence of `Lean.Order.fix` in `e`, pushed on `out` (`none` for
an occurrence that has no instance argument: a bare `Lean.Order.fix`, or one applied to fewer
arguments). An occurrence is an application headed by the constant, at any depth, including the
arguments of another occurrence and the spine of an over-applied one (a function-typed result). -/
partial def collectFix (instIdx : Nat) (out : IO.Ref (Array (Option Expr))) (e : Expr) :
    MetaM Unit :=
  e.forEach' fun s => do
    if s.getAppFn.isConstOf ``Lean.Order.fix then
      let args := s.getAppArgs
      out.modify (·.push args[instIdx]?)
      for a in args do collectFix instIdx out a
      return false
    return true

/-- `e` is a constant, or a projection of one, applied to bound variables and nothing else (`isEven.mutual.1`,
`(m1.mutual k).2.1`, `spinFun.mutual a i`): the constant. Any other structure (a `match`, a `let`, a
literal, a second constant) is `none`. -/
partial def aliasHead? (e : Expr) : Option Name :=
  if e.getAppArgs.all Expr.isBVar then
    match e.getAppFn with
    | .const d _ => some d
    | .proj _ _ s => aliasHead? s
    | .mdata _ s => aliasHead? s
    | _ => none
  else none

/-- How a definition relates to `Lean.Order.fix`: `root`, its value under the leading lambdas is an
application of `Lean.Order.fix`; `member d`, it is a projection of the application of the constant `d`
to its own parameters, `d` is a packed `<first>.mutual` definition and its value is of the root shape (a
function of a `mutual` block, or a function whose arguments `partial_fixpoint` reordered into `d`, as for
a function-typed result); `other`, neither. -/
inductive Shape where
  | root
  | member (block : Name)
  | other

/-- The shape of the definition `c`. A constant without a value is `other`. -/
def shapeOf (c : Name) : MetaM Shape := do
  let some v := (← getConstInfo c).value? | return .other
  let b := instBody v
  if b.getAppFn.isConstOf ``Lean.Order.fix then return .root
  let some d := aliasHead? b | return .other
  -- Only the packed `<first>.mutual` definition of `partial_fixpoint` counts: it is the one name the
  -- instance check follows (`fixpointValues`), and a method that passes its parameters to a recursive
  -- method (`def f n := g n`) is an ordinary definition, not a member.
  unless isMutualName d do return .other
  let some dv := (← getConstInfo d).value? | return .other
  if (instBody dv).getAppFn.isConstOf ``Lean.Order.fix then return .member d else return .other

/-- What is wrong with the bottom of `c`, if anything. -/
def problem (c : Name) : MetaM (Option String) := do
  let (_, vals) ← fixpointValues c
  -- The instance argument of `Lean.Order.fix` is found by the binder info of its type, so a change
  -- of the signature stops the check instead of making it read the wrong argument.
  let (_, fixInsts) ← instBinders ``Lean.Order.fix
  unless fixInsts.size == 1 do
    throwError "Lean.Order.fix has {fixInsts.size} instance arguments; the bottom check reads one"
  let out ← IO.mkRef #[]
  for v in vals do collectFix fixInsts[0]! out v
  let insts ← out.get
  if insts.isEmpty then
    return some s!"{c}: not a partial_fixpoint definition"
  if vals.any (mentions · ``Classical.ofNonempty) then
    return some s!"{c}: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)"
  for inst? in insts do
    let some inst := inst?
      | return some s!"{c}: Lean.Order.fix without its CCPO instance argument, so its bottom is not known"
    if let some bad ← badInstance inst then
      return some s!"{c}: the CCPO instance of Lean.Order.fix is built from {bad}, not from JResult.instCCPO, so its bottom is not div"
  if (← shapeOf c) matches .other then
    return some s!"{c}: Lean.Order.fix occurs in the value, but the definition is not what partial_fixpoint makes (its value is neither Lean.Order.fix at the root nor a projection of one), so its bottom is not known"
  return none

/-- The definitions of the current module whose value contains `Lean.Order.fix`, sorted. -/
def moduleFixpoints : MetaM (Array Name) := do
  let found := (← getEnv).constants.foldStage2 (fun acc n ci =>
    match ci with
    | .defnInfo d => if mentions d.value ``Lean.Order.fix then acc.push n else acc
    | _ => acc) #[]
  return found.qsort Name.lt

/-- What a scan of some constants finds (see "What a scan counts" above). -/
structure Scan where
  /-- The definitions whose value mentions `Lean.Order.fix`, sorted. -/
  checked : Array Name
  /-- The strays, sorted: the members of a packed block that is not among the constants scanned. A
  member has no `Lean.Order.fix` of its own, so it is not in `checked`, and its block is checked by
  nobody unless it is in the scan. -/
  strays : Array Name
  /-- The opaque constants (`partial def`), sorted. -/
  opaques : Array Name
  /-- The number of `partial_fixpoint` functions. -/
  functions : Nat

/-- The number of definitions a scan runs `problem` on. -/
def Scan.checkedCount (sc : Scan) : Nat := sc.checked.size + sc.strays.size

/-- Scan the constants `cis`: the definitions to check, the opaque ones, and the number of
`partial_fixpoint` functions. -/
def scanConstants (cis : Array ConstantInfo) : MetaM Scan := do
  let mut checked : Array Name := #[]
  let mut opaques : Array Name := #[]
  let mut roots : Array Name := #[]
  let mut blocks : NameSet := {}
  let mut members : Array (Name × Name) := #[]
  for ci in cis do
    match ci with
    | .defnInfo d =>
      if mentions d.value ``Lean.Order.fix then checked := checked.push ci.name
      match ← shapeOf ci.name with
      | .root => roots := roots.push ci.name
      | .member b => blocks := blocks.insert b; members := members.push (ci.name, b)
      | .other => pure ()
    | .opaqueInfo _ => opaques := opaques.push ci.name
    | _ => pure ()
  let scanned : NameSet := checked.foldl (·.insert ·) {}
  let strays := members.filterMap fun (m, b) => if scanned.contains b then none else some m
  return { checked := checked.qsort Name.lt, strays := strays.qsort Name.lt,
           opaques := opaques.qsort Name.lt,
           functions := (roots.filter fun r => !blocks.contains r).size + members.size }

/-- The messages of a scan: the problem of each definition to check, then of each stray, then each
opaque constant. -/
def scanProblems (sc : Scan) : MetaM (Array String) := do
  let mut bad : Array String := #[]
  for c in sc.checked do
    if let some msg ← problem c then bad := bad.push msg
  for c in sc.strays do
    if let some msg ← problem c then bad := bad.push msg
  for c in sc.opaques do
    bad := bad.push s!"{c}: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked"
  return bad

/-- `#assert_jresult_fixpoint f g ...`: fails unless each named definition is a
`partial_fixpoint` definition whose bottom is `div`. -/
elab "#assert_jresult_fixpoint " ids:ident+ : command => liftTermElabM do
  for id in ids do
    let c ← realizeGlobalConstNoOverloadWithInfo id
    if let some msg ← problem c then
      throwErrorAt id "{msg}"

/-- `#assert_all_jresult_fixpoints`: the same for every `partial_fixpoint` definition of the current
module. Logs how many it checked. -/
elab "#assert_all_jresult_fixpoints" : command => liftTermElabM do
  let cis := (← getEnv).constants.foldStage2 (fun acc _ ci => acc.push ci) #[]
  let sc ← scanConstants cis
  let bad ← scanProblems sc
  unless bad.isEmpty do
    throwError "{"\n".intercalate bad.toList}"
  logInfo m!"jresult fixpoints checked: {sc.checkedCount}"

/-- `#assert_all_jresult_fixpoints_in M N ...`: the same for every definition of the imported modules
`M`, `N`, ... (a module that the file does not import is an error). A package is scanned whole:
name every one of its modules. Logs how many definitions it checked and how many `partial_fixpoint`
functions it found. -/
elab "#assert_all_jresult_fixpoints_in " ms:ident+ : command => liftTermElabM do
  let env ← getEnv
  let mut cis : Array ConstantInfo := #[]
  for m in ms do
    let some idx := env.getModuleIdx? m.getId
      | throwErrorAt m "the module {m.getId} is not imported by this file"
    cis := cis ++ env.header.moduleData[idx.toNat]!.constants
  let sc ← scanConstants cis
  let bad ← scanProblems sc
  unless bad.isEmpty do
    throwError "{"\n".intercalate bad.toList}"
  let names := ", ".intercalate (ms.toList.map (toString ·.getId))
  logInfo m!"jresult fixpoints checked: {sc.checkedCount} in {names}; partial_fixpoint functions: {sc.functions}"

end AchatesProof.FixpointCheck
