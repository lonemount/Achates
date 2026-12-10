import RvSnap.Cross
open Lean Elab Command Term

/-! M8-T5u review, tools/snapshot.sh: `checkBindings` over the three provers' suite (a snapshot of `make proofs`'s tree), against
a reference reading that takes a declaration's module by `getModuleIdxFor?` alone. `RvSnap.Cross` (written by the tool) holds a
second witness of each suite statement, in its own module. -/
namespace RvSnap.Check

def isStmt (env : Environment) (n : Name) : Bool := (AchatesProof.Templates.templateAttr.getParam? env n).isSome
def target? (env : Environment) (n : Name) : Option Name := (AchatesProof.Templates.witnessAttr.getParam? env n).map (·.theoremName)
/-- The module by its index alone (none for a local declaration), never by a printed name. -/
def idx (env : Environment) (n : Name) : Option Nat := (env.getModuleIdxFor? n).map (·.toNat)

/-- The reviewer's reading of the rule (plan/M8-tasks.md, M8-T5u, item 1). -/
def reference (env : Environment) (l : Array Name) : Array (Name × String) := Id.run do
  let mut out := #[]
  for d in l do
    if isStmt env d then
      unless l.any (fun w => target? env w == some d && idx env w == idx env d) do
        out := out.push (d, s!"theorem {d} has no witness: no verified declaration of its module carries achates_witness_of {d}")
    else if let some t := target? env d then
      unless l.any (fun s => s == t && isStmt env s && idx env s == idx env d) do
        out := out.push (d, s!"witness {d} names {t}, which is no verified statement of its module")
  return out

/-- info: rv-snap: 12 statements, 12 witnesses, 12 cross witnesses; 63 lists agree -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  let sorted (a : Array Name) := a.qsort Name.quickLt
  let tagged (p : Name) := sorted <| env.constants.toList.toArray.filterMap fun (n, _) =>
    if p.isPrefixOf (AchatesProof.Templates.moduleOf env n) && (isStmt env n || (target? env n).isSome) then some n else none
  let suite := tagged `ProofRegression
  let cross := tagged `RvSnap.Cross
  for n in suite ++ cross do AchatesProof.Templates.verify n
  let stmts := suite.filter (isStmt env)
  let wits := suite.filter (fun n => (target? env n).isSome)
  unless stmts.size == 12 && wits.size == 12 && cross.size == 12 do throwError "sizes {stmts.size} {wits.size} {cross.size}"
  let mut lists : Array (Array Name) := #[suite, suite.reverse, suite ++ cross, cross ++ suite, cross, stmts ++ cross, cross ++ stmts]
  for i in [:suite.size] do lists := lists.push (suite.eraseIdx! i)
  -- each statement's own witness replaced by the other module's
  for w in wits do
    let some c := cross.find? (fun c => target? env c == target? env w) | throwError "no cross witness for {w}"
    lists := lists.push ((suite.erase w).push c)
  -- each statement removed with its witness kept
  for s in stmts do lists := lists.push ((suite.erase s) ++ cross)
  -- interleavings by a fixed stride
  for k in [1:9] do
    let all := suite ++ cross
    lists := lists.push ((List.range all.size).toArray.map fun i => all[(i * (2 * k + 1)) % all.size]!)
  let mut n : Nat := 0
  for l in lists do
    let got := AchatesProof.Templates.checkBindings env l
    let want := reference env l
    unless got == want do throwError "list {n}: want {repr want}, got {repr got}"
    n := n + 1
  unless (AchatesProof.Templates.checkBindings env suite).isEmpty do throwError "the suite has failures"
  unless (AchatesProof.Templates.checkBindings env (suite ++ cross)).size == 12 do throwError "cross witnesses not all refused"
  unless (AchatesProof.Templates.checkBindings env (stmts ++ cross)).size == 24 do throwError "statements with only cross witnesses: want 24"
  logInfo m!"rv-snap: 12 statements, 12 witnesses, 12 cross witnesses; {n} lists agree"

end RvSnap.Check
