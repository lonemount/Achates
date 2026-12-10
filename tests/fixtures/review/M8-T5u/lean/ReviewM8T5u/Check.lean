import ReviewM8T5u.B
import ReviewM8T5u.A.Sub
open Lean Elab Command Term

/-! M8-T5u review: `AchatesProof.Templates.checkBindings` and `moduleOf` over imported declarations, as the listing program
calls them (every suite declaration imported). Each list is first accepted by `verify`, declaration by declaration (the
function's precondition). The expected pairs are written from the task's text (plan/M8-tasks.md, M8-T5u, item 1), and every
generated list is compared with a reference reading that takes a declaration's module by its module index only. -/
namespace ReviewM8T5u.Check

def stmt? (env : Environment) (n : Name) : Bool := (AchatesProof.Templates.templateAttr.getParam? env n).isSome
def target? (env : Environment) (n : Name) : Option Name := (AchatesProof.Templates.witnessAttr.getParam? env n).map (·.theoremName)

/-- The witnesses of `stmt` declared in module `m`, by the witness tag (not by name). -/
def witnessesIn (env : Environment) (stmt m : Name) : Array Name :=
  (env.constants.toList.toArray.filterMap fun (n, _) =>
    if target? env n == some stmt && AchatesProof.Templates.moduleOf env n == m then some n else none).qsort Name.quickLt

/-- The task's two sentences, the names by `Name.toString`. -/
def noWitness (d : Name) : Name × String :=
  (d, "theorem " ++ d.toString ++ " has no witness: no verified declaration of its module carries achates_witness_of " ++ d.toString)
def noStatement (w t : Name) : Name × String :=
  (w, "witness " ++ w.toString ++ " names " ++ t.toString ++ ", which is no verified statement of its module")

/-- The reviewer's reading of item 1: a declaration's module by `getModuleIdxFor?` (every one here is imported), names by
`Name` equality; one pair per failing entry, in the order of the list. -/
def reference (env : Environment) (l : Array Name) : Array (Name × String) := Id.run do
  let idx (n : Name) := (env.getModuleIdxFor? n).map (·.toNat)
  let mut out := #[]
  for d in l do
    if stmt? env d then
      unless l.any (fun w => target? env w == some d && idx w == idx d) do out := out.push (noWitness d)
    else if let some t := target? env d then
      unless l.any (fun s => s == t && stmt? env s && idx s == idx d) do out := out.push (noStatement d t)
  return out

def expect (label : String) (verified : Array Name) (want : Array (Name × String)) : TermElabM Unit := do
  for d in verified do AchatesProof.Templates.verify d
  let got := AchatesProof.Templates.checkBindings (← getEnv) verified
  unless got == want do
    throwError "{label}: want {repr want}, got {repr got}"

def one (env : Environment) (stmt m : Name) : TermElabM Name := do
  let ws := witnessesIn env stmt m
  unless ws.size == 1 do throwError "want one witness of {stmt} in {m}, got {ws}"
  return ws[0]!

/-- info: review Check: named cases ok; 1400 generated lists agree with the reference -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  let mA := `ReviewM8T5u.A
  let mB := `ReviewM8T5u.B
  let mSub := `ReviewM8T5u.A.Sub
  let s := ``ReviewM8T5u.A.s
  let xyQ := Name.str `ReviewM8T5u.A "x.y"
  let xy := ``ReviewM8T5u.A.x.y
  let pq := Name.str `ReviewM8T5u.A "p q"
  let ptq := Name.str `ReviewM8T5u.A "p\tq"
  let pnq := Name.str `ReviewM8T5u.A "p\nq"
  let onlyB := ``ReviewM8T5u.A.onlyB
  let t := ``ReviewM8T5u.B.t
  -- The premises: the twins are distinct declarations that print alike unescaped or blanked.
  unless xyQ != xy && xyQ.toString (escape := false) == xy.toString (escape := false) do throwError "premise: x.y twins"
  unless pq != ptq && pq != pnq && ptq != pnq do throwError "premise: p q twins"
  unless [xy, xyQ, pq, ptq, pnq].all (fun n => stmt? env n) do throwError "premise: the twins are statements"
  -- moduleOf: the module index's name, the main module for none; neither the namespace nor the name decides.
  let hidden := Name.mkNum (`_private ++ mA) 0 ++ `ReviewM8T5u.A.hidden
  unless (env.find? hidden).isSome do throwError "premise: private name {hidden}"
  for (n, m) in [(s, mA), (xy, mA), (ptq, mA), (pnq, mA), (onlyB, mA), (t, mB), (``Nat.add, `Init.Prelude), (hidden, mA)] do
    unless AchatesProof.Templates.moduleOf env n == m do
      throwError "moduleOf {n}: want {m}, got {AchatesProof.Templates.moduleOf env n}"
  unless AchatesProof.Templates.moduleOf env `ReviewM8T5u.Check.absent == env.mainModule && env.mainModule == `ReviewM8T5u.Check do
    throwError "moduleOf of an absent name: want the main module"
  let wAs ← one env s mA
  let wBs ← one env s mB
  let wSubs ← one env s mSub
  let wxyQ ← one env xyQ mA
  let wpq ← one env pq mA
  let wBonly ← one env onlyB mB
  let wSubOnly ← one env onlyB mSub
  let wt ← one env t mB
  for (n, m) in [(wAs, mA), (wBs, mB), (wSubs, mSub), (wSubOnly, mSub), (wt, mB)] do
    unless AchatesProof.Templates.moduleOf env n == m do throwError "moduleOf {n}: want {m}"
  unless [xy, ptq, pnq].all (fun d => [mA, mB, mSub].all fun m => (witnessesIn env d m).isEmpty) do
    throwError "premise: x.y, p<TAB>q and p<LF>q have no witness"
  -- Pairs within a module.
  expect "pair A" #[s, wAs] #[]
  expect "pair B" #[wt, t] #[]
  -- A witness of another module: both pairs, either order; the own module's witness supplies the statement.
  expect "other module" #[s, wBs] #[noWitness s, noStatement wBs s]
  expect "other module, reversed" #[wBs, s] #[noStatement wBs s, noWitness s]
  expect "other module beside a pair" #[wBs, s, wAs] #[noStatement wBs s]
  expect "witnessed only elsewhere" #[onlyB, wBonly] #[noWitness onlyB, noStatement wBonly onlyB]
  -- A module named under the statement's module is another module.
  expect "sub-module" #[s, wSubs] #[noWitness s, noStatement wSubs s]
  expect "sub-module beside a pair" #[wSubs, wAs, s] #[noStatement wSubs s]
  expect "sub-module and other module" #[wSubOnly, onlyB, wBonly]
    #[noStatement wSubOnly onlyB, noWitness onlyB, noStatement wBonly onlyB]
  -- Twins: the witness of one name supplies neither its twin nor a statement that is not in the list.
  expect "twins x.y" #[xyQ, xy, wxyQ] #[noWitness xy]
  expect "twin x.y alone" #[xy, wxyQ] #[noWitness xy, noStatement wxyQ xyQ]
  expect "twins p q" #[ptq, wpq, pq, pnq] #[noWitness ptq, noWitness pnq]
  expect "twins p<TAB>q, p<LF>q alone" #[wpq, ptq, pnq] #[noStatement wpq pq, noWitness ptq, noWitness pnq]
  -- Order: one pair per failing entry, in the order of the list.
  expect "order" #[wBonly, s, xy, wt, ptq, wAs, t, onlyB, wSubs]
    #[noStatement wBonly onlyB, noWitness xy, noWitness ptq, noWitness onlyB, noStatement wSubs s]
  expect "empty" #[] #[]
  -- Generated lists against the reference: every list of one to three distinct entries of the universe, in its order
  -- and reversed; the universe without each entry; the universe by eight strides.
  let u : Array Name := #[s, xyQ, xy, pq, ptq, pnq, onlyB, t, wAs, wBs, wSubs, wxyQ, wpq, wBonly, wSubOnly, wt]
  for d in u do AchatesProof.Templates.verify d
  let mut lists : Array (Array Name) := #[]
  for i in [:u.size] do
    lists := lists.push #[u[i]!]
    lists := lists.push (u.eraseIdx! i)
    for j in [i+1:u.size] do
      lists := lists.push #[u[i]!, u[j]!]
      lists := lists.push #[u[j]!, u[i]!]
      for k in [j+1:u.size] do
        lists := lists.push #[u[i]!, u[j]!, u[k]!]
        lists := lists.push #[u[k]!, u[j]!, u[i]!]
  for k in [1:9] do
    lists := lists.push ((List.range u.size).toArray.map fun i => u[(i * (2 * k + 1)) % u.size]!)
  let mut n : Nat := 0
  for l in lists do
    let got := AchatesProof.Templates.checkBindings env l
    let want := reference env l
    unless got == want do throwError "generated list {l}: want {repr want}, got {repr got}"
    n := n + 1
  logInfo m!"review Check: named cases ok; {n} generated lists agree with the reference"

end ReviewM8T5u.Check
