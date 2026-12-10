import AchatesProof

/-! The reviewer's check commands for M8-T3c (`Stmt.lean`, `Meaning.lean`). -/

open Lean Elab Command Meta

set_option linter.unusedVariables false

namespace ReviewM8T3c

/-- The reviewer's term with its beta-redexes reduced. The command (`AchatesProof/Templates.lean`) puts each checked hole
term into the schema as an assigned metavariable, and instantiating it reduces an applied hole: `$pre $args*` with
`pre := fun _ => True` is `True`, `$post $args* r` with `post := fun n r => …` is the body at `n` and `r`. The reviewer
writes the schema as the template has it, holes applied, and requires the theorem's type to be exactly its reduct. -/
def reduct (e : Expr) : MetaM Expr := Core.betaReduce e

elab "#review_stmt " thm:ident kind:str " : " ty:term : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload thm
  let ci ← getConstInfo n
  unless ci matches .thmInfo _ do throwError "{n} is not a theorem"
  match AchatesProof.templateOf? (← getEnv) n with
  | some (k, _) => unless k == kind.getString do throwError "{n}: template {k}, want {kind.getString}"
  | none => throwError "{n} has no achates_template attribute"
  liftTermElabM do
    let e ← Term.elabTerm ty (some (.sort .zero))
    Term.synthesizeSyntheticMVarsNoPostponing
    let e ← reduct (← instantiateMVars e)
    unless e.eqv ci.type do
      throwError "the statement of {n} is not the reviewer's instance of its schema:\n  {ci.type}\nwant\n  {e}"

elab "#review_witness " thm:ident " : " ty:term : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload thm
  let env ← getEnv
  let ws := env.constants.toList.filterMap fun (d, ci) =>
    if AchatesProof.witnessOf? env d == some n then some (d, ci) else none
  if ws.isEmpty then throwError "{n} has no witness"
  liftTermElabM do
    let e ← Term.elabTerm ty (some (.sort .zero))
    Term.synthesizeSyntheticMVarsNoPostponing
    let e ← reduct (← instantiateMVars e)
    for (d, ci) in ws do
      unless ci matches .thmInfo _ do throwError "witness {d} is not a theorem"
      unless e.eqv ci.type do throwError "witness {d} of {n} states\n  {ci.type}\nwant\n  {e}"

/-- The proof modules' own constants a declaration's type reaches, through their values; and the others it reaches. -/
partial def reach (env : Environment) (root : Name) : NameSet × NameSet := Id.run do
  let own (c : Name) : Bool := match env.getModuleIdxFor? c with
    | some i => (env.header.moduleNames[i.toNat]!).toString.startsWith "ProofRegression.Algo"
    | none => false
  let mut todo : Array Name := #[root]
  let mut seen : NameSet := {}
  let mut mine : NameSet := {}
  let mut other : NameSet := {}
  while h : todo.size > 0 do
    let c := todo.back
    todo := todo.pop
    if seen.contains c then continue
    seen := seen.insert c
    let some ci := env.find? c | continue
    let body : Array Expr := if c == root then #[ci.type] else
      match ci with
      | .defnInfo d => #[d.type, d.value]
      | .thmInfo t => #[t.type]
      | _ => #[ci.type]
    for e in body do
      for d in e.getUsedConstants do
        if own d then
          mine := mine.insert d
          todo := todo.push d
        else other := other.insert d
  (mine, other)

elab "#review_closure " thm:ident " own " own:ident* " models " models:str* : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverload thm
  let env ← getEnv
  let (mine, other) := reach env n
  let want ← own.toList.mapM fun i => liftCoreM <| realizeGlobalConstNoOverload i.raw
  let got := mine.toList.filter (fun c => !c.isInternalDetail)
  let extra := got.filter (fun c => !want.contains c)
  let missing := want.filter (fun c => !mine.contains c)
  unless extra.isEmpty && missing.isEmpty do
    throwError "{n} reaches the proof modules' {got}; want {want} (extra {extra}, missing {missing})"
  for c in mine.toList do
    match env.find? c with
    | some (.defnInfo _) | some (.thmInfo _) | some (.ctorInfo _) | some (.inductInfo _) | some (.recInfo _) => pure ()
    | _ => throwError "{n} reaches {c}, which is not a definition"
  let modelMods := models.toList.map (·.getString)
  for c in other.toList do
    let some i := env.getModuleIdxFor? c | throwError "{n} reaches {c}, in no module"
    let m := (env.header.moduleNames[i.toNat]!).toString
    unless m.startsWith "Init" || m.startsWith "AchatesExec" || modelMods.contains m do
      throwError "{n} reaches {c} of module {m}"
    if let some (.axiomInfo _) := env.find? c then throwError "{n} reaches the axiom {c}"
    if let some (.opaqueInfo _) := env.find? c then throwError "{n} reaches the opaque {c}"

/-- The axioms each named declaration rests on are Lean's three standard ones, no more (nothing assumed, no native evaluation). -/
elab "#review_axioms " ns:ident* : command => do
  for i in ns do
    let n ← liftCoreM <| realizeGlobalConstNoOverload i.raw
    let ax ← liftCoreM <| Lean.collectAxioms n
    for a in ax do
      unless a == ``propext || a == ``Classical.choice || a == ``Quot.sound do
        throwError "{n} rests on {a}"

end ReviewM8T3c
