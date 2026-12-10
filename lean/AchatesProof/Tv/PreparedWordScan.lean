import AchatesProof.Tv.SelectedRows

/-! Merge selected scans with bounded nodes, keeping names as an ordered
source tree. No node evaluates the append of its children's name lists. -/
namespace Sem.Tv.PreparedWordScan

inductive Results {α : Type} (scan : α → WordScan) :
    List α → List Bool → List (List String) → Prop where
  | nil : Results scan [] [] []
  | cons {item : α} {items : List α} {cha : Bool} {chas : List Bool}
      {names : List String} {rest : List (List String)}
      (head : scan item = {cha, names}) (tail : Results scan items chas rest) :
      Results scan (item :: items) (cha :: chas) (names :: rest)

theorem merge_results {α : Type} (scan : α → WordScan)
    (items : List α) (chas : List Bool) (names : List (List String))
    (checked : Results scan items chas names) :
    wordsMerge (items.map scan) = {cha := chas.any id, names := names.flatten} := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    change wordsMerge _ = _ at ih
    simp only [List.map_cons, wordsMerge, List.foldl_cons,
      ExpectedWords.merge_nil_left]
    rw [ExpectedWords.fold_merge, ih, head]
    rfl

theorem merge_leaf (items : List WordScan) (chas : List Bool) (names : List (List String))
    (checked : Results id items chas names) :
    wordsMerge items = {cha := chas.any id, names := names.flatten} := by
  simpa only [List.map_id] using merge_results id items chas names checked

theorem merge_parts (parts : List (List WordScan)) (chas : List Bool)
    (names : List (List String)) (checked : Results wordsMerge parts chas names) :
    wordsMerge parts.flatten = {cha := chas.any id, names := names.flatten} := by
  rw [ExpectedWords.wordsMerge_flatten]
  exact merge_results wordsMerge parts chas names checked

end Sem.Tv.PreparedWordScan

namespace AchatesProof.Tv.PreparedWordScan
open Lean Meta

structure Fact where
  cha : Bool
  names : Expr
  value : Expr
  equation : Expr

private initialize items : EnvExtension (ClosedMetadata.Cache Fact) ← ClosedMetadata.register Fact
private initialize sources : EnvExtension (ClosedMetadata.Cache Fact) ← ClosedMetadata.register Fact

private def query (source : Expr) : MetaM Expr := mkAppM ``Sem.wordsMerge #[source]

def get (source : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? sources (← query source)
    | throwError "tv.scan.unprepared"
  return fact

/-- One record's scan, including its own type-name list. Only this command
evaluates a name list; no document/selected-source node does so. -/
def prepareItem (item : Expr) : MetaM Fact := do
  if item.hasFVar || item.hasMVar || item.hasLooseBVars then throwError "tv.scan.open"
  if let some fact ← ClosedMetadata.find? items item then return fact
  let raw ← withTransparency .all <| Meta.reduce item
  unless raw.isAppOfArity ``Sem.WordScan.mk 2 do throwError "tv.scan.item"
  let flag := raw.getAppArgs[0]!
  unless flag.isConstOf ``Bool.true || flag.isConstOf ``Bool.false do
    throwError "tv.scan.cha"
  let cha := flag.isConstOf ``Bool.true
  let mut rest := raw.getAppArgs[1]!
  let mut entries := #[]
  while rest.isAppOfArity ``List.cons 3 do
    entries := entries.push rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
  unless rest.isAppOfArity ``List.nil 1 do throwError "tv.scan.names"
  let names ← Source.namedRecordList (mkConst ``String) entries
  let value ← DocumentFacts.namedValue (mkApp2 (mkConst ``Sem.WordScan.mk) (toExpr cha) names)
  let equation ← DocumentFacts.equation item value
  let fact := {cha, names, value, equation}
  ClosedMetadata.remember items item fact
  return fact

/-- Exactly one prepared source node. Child scans must already be named. -/
def prepare (source : Expr) : MetaM Fact := do
  let key ← query source
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.scan.open"
  if let some fact ← ClosedMetadata.find? sources key then return fact
  let node ← Source.get source
  unless node.element == mkConst ``Sem.WordScan do throwError "tv.scan.type"
  let fact ← match node.shape with
    | .link child => get child
    | shape => do
      let (children, isLeaf) := match shape with
        | .leaf entries => (entries, true)
        | .join children => (children, false)
        | .link _ => (#[], false)
      let input ← if isLeaf then pure (mkConst ``Sem.WordScan) else inferType source
      let scan ← if isLeaf then withLocalDeclD `scan input fun scan => mkLambdaFVars #[scan] scan
        else pure (mkConst ``Sem.wordsMerge)
      let mut entries ← mkListLit input []
      let mut chas ← mkListLit (mkConst ``Bool) []
      let mut names ← mkListLit (← inferType (← mkListLit (mkConst ``String) [])) []
      let mut checked := mkAppN (mkConst ``Sem.Tv.PreparedWordScan.Results.nil) #[input, scan]
      let mut cha := false
      for child in children.toList.reverse do
        let fact ← if isLeaf then do
            let some fact ← ClosedMetadata.find? items child | throwError "tv.scan.item.unprepared"
            pure fact
          else get child
        checked := mkAppN (mkConst ``Sem.Tv.PreparedWordScan.Results.cons)
          #[input, scan, child, entries, toExpr fact.cha, chas, fact.names, names,
            fact.equation, checked]
        entries ← mkAppM ``List.cons #[child, entries]
        chas ← mkAppM ``List.cons #[toExpr fact.cha, chas]
        names ← mkAppM ``List.cons #[fact.names, names]
        cha := fact.cha || cha
      let joined ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[names])
      discard <| Source.prepare joined
      let value ← DocumentFacts.namedValue (mkApp2 (mkConst ``Sem.WordScan.mk) (toExpr cha) joined)
      let theoremName := if isLeaf then ``Sem.Tv.PreparedWordScan.merge_leaf
        else ``Sem.Tv.PreparedWordScan.merge_parts
      let proof ← mkAppM theoremName #[entries, chas, names, checked]
      let rhs := (← inferType proof).getAppArgs[2]!
      let proof ← mkEqTrans proof (← DocumentFacts.equation rhs value)
      pure {cha, names := joined, value, equation := proof}
  let transported ← withLocalDeclD `scans (← inferType source) fun scans => do
    mkCongrArg (← mkLambdaFVars #[scans] (← query scans)) node.equation
  let equation ← DocumentFacts.proof (← mkEqTrans transported fact.equation)
  let fact := {fact with equation}
  ClosedMetadata.remember sources key fact
  return fact

private def selectedMapper (active : Expr) : MetaM Expr :=
  mkAppM ``Sem.Tv.SelectedRows.selected #[active, mkConst ``Sem.Tv.SelectedRows.scanRow]

def prepareRecord (record : Expr) : MetaM Unit := do
  let row ← SourceRows.record record (mkConst ``Sem.Tv.SelectedRows.scanRow)
  let node ← Source.get row.value
  let .leaf entries := node.shape | throwError "tv.scan.record.form"
  -- scanRow contributes at most one scan, including a refused record's zero.
  unless entries.size ≤ 1 do throwError "tv.scan.record.bound"
  for item in entries do discard <| prepareItem item
  discard <| prepare row.value

def prepareMember (record active : Expr) : MetaM Unit := do
  let row ← SourceRows.record record (← selectedMapper active)
  -- A selected member either reuses its record's scan, or is an empty leaf.
  discard <| prepare row.value

def preparePart (source active : Expr) : MetaM Unit := do
  let row ← SourceRows.get source (← selectedMapper active)
  discard <| prepare row.value

elab "achates_tv_word_record " record:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareRecord (← instantiateMVars record)

elab "achates_tv_word_member " record:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareMember (← instantiateMVars record) (← instantiateMVars active)

elab "achates_tv_word_rows " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart (← instantiateMVars source) (← instantiateMVars active)

end AchatesProof.Tv.PreparedWordScan
